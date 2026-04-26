function login(event) {
  event.preventDefault(); // Sprijecava refresh stranice
  email = document.getElementById("email").value;
  lozinka = document.getElementById("lozinka").value;
  inData = {
    projekt: "p_jculo", //p_common
    procedura: "p_login",
    email: email,
    lozinka: lozinka,
  };

  outData = fetchData(inData);
  if (outData.data[0].tipkorisnika == 1) {
    window.location.href = "pocetnaKorisnik.html";
    sessionStorage.setItem("userType", "korisnik");
  } else {
    window.location.href = "pocetnaAdmin.html";
    sessionStorage.setItem("userType", "admin");
  }
}

function getCars() {
  //u ruteru sqldev p_zupanije poziva p_cars
  inData = {
    projekt: "p_jculo",
    procedura: "p_zupanije",
  };

  outData = fetchData(inData);
  return outData;
}
