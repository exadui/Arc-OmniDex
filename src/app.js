const connectBtn = document.getElementById('connect-btn');
async function initNode() {
    if (window.ethereum) {
        const provider = new ethers.providers.Web3Provider(window.ethereum);
        await provider.send("eth_requestAccounts", []);
        connectBtn.innerText = "NODE_ACTIVE";
    }
}
connectBtn.onclick = initNode;
