// function sendMsg(){
//   let msg = document.getElementById("msg").value;

//   fetch("../chat/send.php",{
//     method:"POST",
//     headers:{'Content-Type':'application/x-www-form-urlencoded'},
//     body:"message="+msg
//   }).then(()=>{ document.getElementById("msg").value=""; });
// }

// function loadMsg(){
//   fetch("load.php")
//   .then(res=>res.text())
//   .then(data=>{ document.getElementById("messages").innerHTML=data; });
// }

// setInterval(loadMsg,1000);


// fetch messages every 1 second
setInterval(() => {
  fetch("../chat/fetch.php")
    .then(res => res.text())
    .then(data => {
      document.getElementById("chatBox").innerHTML = data;
    });
}, 1000);

// send message
document.getElementById("chatForm").addEventListener("submit", function(e){
  e.preventDefault();

  let msg = document.getElementById("message").value;

  fetch("../chat/send.php", {
    method: "POST",
    headers: {"Content-Type": "application/x-www-form-urlencoded"},
    body: "message=" + msg
  });

  document.getElementById("message").value = "";
});
