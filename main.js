const {app,BrowserWindow,session}=require('electron');
app.commandLine.appendSwitch('autoplay-policy','no-user-gesture-required');
app.whenReady().then(()=>{
 session.defaultSession.webRequest.onBeforeRequest({urls:['http://*/*','https://*/*']},(d,cb)=>cb({cancel:true}));
 const w=new BrowserWindow({width:1280,height:800,title:'RETAIL LIFE : SUPERMARKET SIMULATOR',autoHideMenuBar:true,webPreferences:{contextIsolation:true,nodeIntegration:false,sandbox:true}});
 w.webContents.setWindowOpenHandler(()=>({action:'deny'}));
 w.loadFile('game.html');
});
app.on('window-all-closed',()=>app.quit());
