using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Net;
using System.Net.Sockets;
using System.Text;
using System.Threading;

internal static class StartStudyApp {
    private static string root;
    private static readonly Dictionary<string,string> mime = new Dictionary<string,string>(StringComparer.OrdinalIgnoreCase) {
        {".html","text/html; charset=utf-8"},{".js","text/javascript; charset=utf-8"},{".mjs","text/javascript; charset=utf-8"},
        {".json","application/json"},{".wasm","application/wasm"},{".mp3","audio/mpeg"},{".png","image/png"},{".ico","image/x-icon"},
        {".ttf","font/ttf"},{".otf","font/otf"},{".css","text/css; charset=utf-8"},{".svg","image/svg+xml"}
    };
    static int Main(string[] args) {
        root = Path.GetFullPath(Path.Combine(AppDomain.CurrentDomain.BaseDirectory,"web")) + Path.DirectorySeparatorChar;
        if (!File.Exists(Path.Combine(root,"index.html"))) { Console.Error.WriteLine("Please extract the complete ZIP before launching."); return 1; }
        bool test = args.Length == 2 && args[0] == "--serve-only";
        int port = test ? int.Parse(args[1]) : 0;
        var listener = new TcpListener(IPAddress.Loopback,port);
        listener.Start();
        port = ((IPEndPoint)listener.LocalEndpoint).Port;
        var url = "http://127.0.0.1:" + port + "/";
        Console.WriteLine("Minna Textbook Companion: " + url);
        Console.WriteLine("Keep this window open. To stop the app, close this window.");
        if (!test) {
            try { Process.Start(new ProcessStartInfo(url) { UseShellExecute = true }); }
            catch (Exception) { Console.WriteLine("Open the displayed address in Edge or Chrome."); }
        }
        for (;;) {
            var client = listener.AcceptTcpClient();
            ThreadPool.QueueUserWorkItem(delegate { Serve(client,port); });
        }
    }
    static void Serve(TcpClient client, int port) {
        using(client) {
            try {
                client.ReceiveTimeout = 2500;
                client.SendTimeout = 5000;
                using (var stream=client.GetStream())
                using (var reader=new StreamReader(stream,Encoding.ASCII,false,1024,true)) {
                    string first=reader.ReadLine();
                    if (String.IsNullOrEmpty(first) || first.Length>2048) return;
                    string[] parts=first.Split(' ');
                    if(parts.Length<3 || (parts[0]!="GET" && parts[0]!="HEAD")) { Send(stream,"405 Method Not Allowed", "text/plain",0); return; }
                    string header, host=null;
                    for (int i=0;i<64;i++) {
                        header=reader.ReadLine();
                        if(String.IsNullOrEmpty(header)) break;
                        if(header.Length>4096) return;
                        if(header.StartsWith("Host:",StringComparison.OrdinalIgnoreCase)) host=header.Substring(5).Trim();
                    }
                    if (host!="127.0.0.1:"+port) { Send(stream,"400 Bad Request","text/plain",0); return; }
                    string rel=Uri.UnescapeDataString(parts[1].Split('?')[0]);
                    if(!rel.StartsWith("/") || rel.IndexOf('\\')>=0 || rel.IndexOf(':')>=0 || rel.IndexOf('\0')>=0) { Send(stream,"400 Bad Request","text/plain",0); return; }
                    rel = rel.TrimStart('/');
                    if (rel.Length==0) rel="index.html";
                    if (Array.Exists(rel.Split('/'),x=>x==".." || x==".")) { Send(stream,"404 Not Found","text/plain",0); return; }
                    string file=Path.GetFullPath(Path.Combine(root,rel));
                    if(!file.StartsWith(root,StringComparison.OrdinalIgnoreCase) || !File.Exists(file)) { Send(stream,"404 Not Found","text/plain",0); return; }
                    string type;
                    if (!mime.TryGetValue(Path.GetExtension(file),out type)) type="application/octet-stream";
                    using(var bytes=File.OpenRead(file)) {
                        Send(stream,"200 OK",type,bytes.Length);
                        if(parts[0]=="GET") bytes.CopyTo(stream);
                    }
                }
            } catch (IOException) {} catch (SocketException) {} catch (ArgumentException) {} catch (UnauthorizedAccessException) {}
        }
    }
    static void Send(Stream stream,string status,string mime,long len) {
        var headers=Encoding.ASCII.GetBytes("HTTP/1.1 " + status + "\r\nContent-Type: " + mime + "\r\nContent-Length: " + len + "\r\nConnection: close\r\nCache-Control: no-store\r\nX-Content-Type-Options: nosniff\r\nCross-Origin-Opener-Policy: same-origin\r\nCross-Origin-Embedder-Policy: require-corp\r\n\r\n");
        stream.Write(headers,0,headers.Length);
    }
}
