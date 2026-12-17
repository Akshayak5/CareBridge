api("/health")
  .then((d) => { document.getElementById("status").textContent = d.status; })
  .catch(() => { document.getElementById("status").textContent = "backend unreachable"; });
