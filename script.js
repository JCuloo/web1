const method = "POST";
const url = "https://dev.vub.zone/sandbox/router.php";

document.addEventListener("DOMContentLoaded", () => {
  document.querySelectorAll(".faq-question").forEach((button) => {
    button.addEventListener("click", () => {
      const answer = button.nextElementSibling;
      answer.style.display =
        answer.style.display === "block" ? "none" : "block";
    });
  });
});

function fetchData(inData) {
  let result;
  $.ajax({
    url: url,
    method: method,
    data: inData,
    success: function (data) {
      result = data;
    },
    fail: function (jqXHR, textStatus) {
      console.log("Greška");
    },
    async: false,
  });
  //console.log(result);
  return JSON.parse(result);
}

function updateNavbarLinks() {
  // Dohvati spremljeni tip korisnika
  let userType = sessionStorage.getItem("userType");

  let homeLink = document.getElementById("homeLink");
  let faqLink = document.getElementById("faqLink");

  // Postavi ispravne linkove za admina i korisnika
  if (homeLink && faqLink) {
    if (userType === "admin") {
      document
        .getElementById("homeLink")
        .setAttribute("href", "pocetnaAdmin.html");
      document
        .getElementById("faqLink")
        .setAttribute("href", "pocetnaAdmin.html#FAQ");
    } else {
      document
        .getElementById("homeLink")
        .setAttribute("href", "pocetnaKorisnik.html");
      document
        .getElementById("faqLink")
        .setAttribute("href", "pocetnaKorisnik.html#FAQ");
    }
  }
}
/*
function addFooter() {
  const footerHTML = `
  <div class="footer-content">
        <p>📍 Adresa: Ulica 123, Zagreb, Hrvatska</p>
        <p>📞 Telefon: +385 91 123 4567</p>
        <p>📧 Email: info@rentacar.com</p>
      </div>
  `;
  //document.getElementById("footer").innerHTML = footerHTML;
}
  */
/*
function carsAddNav() {
  let userType = sessionStorage.getItem("userType");
  let navHTML = "";
  if (userType === "admin") {
    navHTML = `
  <div class="main_header_logo">
        <a href=""><img src="pictures/electric-car.png" alt="" /></a>
      </div>
      <a href="">Home</a>

      <a href="cars.html">Cars</a>

      <a href="#FAQ">FAQ</a>

      <a href="#footer">Contact</a>
      <a href="">Manage</a>

      <a href="login.html" class="split"
        ><img src="pictures/user.png" alt=""
      /></a>
  `;
  } else {
    navHTML = `
 <div class="main_header_logo">
        <a href=""><img src="pictures/electric-car.png" alt="" /></a>
      </div>
      <a href="">Home</a>

      <a href="cars.html">Cars</a>

      <a href="#FAQ">FAQ</a>

      <a href="#footer">Contact</a>

      <a href="login.html" class="split"
        ><img src="pictures/user.png" alt=""
      /></a>
  `;
  }
  document.getElementById("main-nav").innerHTML = navHTML;
}

document.addEventListener("DOMContentLoaded", carsAddNav);*/
/*document.addEventListener("DOMContentLoaded", addFooter);*/
document.addEventListener("DOMContentLoaded", updateNavbarLinks);

function LoadCars() {
  data = getCars();
  const container = document.getElementById("vehicleContainer");
  container.innerHTML = ""; // Čisti prethodni sadržaj
  console.log(data);
  data.data.forEach((vehicle) => {
    const card = document.createElement("div");
    card.classList.add("cardCars");
    card.innerHTML = `
          <img src="${vehicle.slika || "placeholder.jpg"}" alt="${
      vehicle.model
    }">
          <h3>${vehicle.proizvodac} ${vehicle.model}</h3>
          <p>Godina: ${vehicle.godProizvodnje}</p>
          <p>Cijena: ${vehicle.cijena} €</p>
      `;
    container.appendChild(card);
  });
}
document.addEventListener("DOMContentLoaded", LoadCars);

function TyCars(tipMotora) {
  data = getCars();
  const container = document.getElementById("vehicleContainer");
  container.innerHTML = ""; // Čisti prethodni sadržaj
  console.log(data);
  data.data.forEach((vehicle) => {
    if (tipMotora == vehicle.tipMotora) {
      const card = document.createElement("div");
      card.classList.add("cardCars");
      card.innerHTML = `
          <img src="${vehicle.slika || "placeholder.jpg"}" alt="${
        vehicle.model
      }">
          <h3>${vehicle.proizvodac} ${vehicle.model}</h3>
          <p>Godina: ${vehicle.godProizvodnje}</p>
          <p>Cijena: ${vehicle.cijena} €</p>
      `;
      container.appendChild(card);
    }
  });
}
