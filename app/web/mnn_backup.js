globalThis.mnnDownloadBackup = (data) => {
  const url=URL.createObjectURL(new Blob([data],{type:'application/json'}));
  const link=document.createElement('a');
  link.href=url;
  link.download='mnn-progress-v1.json';
  document.body.append(link);
  link.click();
  link.remove();
  setTimeout(()=>URL.revokeObjectURL(url),1000);
};
globalThis.mnnReadBackup = () => new Promise((resolve,reject) => {
  const input=document.createElement('input');
  input.type='file'; input.accept='.json,application/json';
  input.style.display='none';
  const finish=(value)=>{input.remove();resolve(value);};
  input.addEventListener('cancel',()=>finish(''),{once:true});
  input.addEventListener('change',async()=>{
    const chosen=input.files?.[0];
    if(!chosen){finish('');return;}
    if(chosen.size>65536){input.remove();reject(new Error('File too large'));return;}
    try{finish(await chosen.text());}
    catch(error){input.remove();reject(error);}
  },{once:true});
  document.body.append(input);
  input.click();
});
