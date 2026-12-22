/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */
/* ==========================================================
   home.js  -  JavaScript for home.jsp
   Designed and developed by Suvetha.

   What this file does (in order):
     1. Dark / Light theme switch
     2. Hero photo changer
     3. Offer popup
     4. Cuisine buttons + search box (filter restaurants)
     5. Cards slide up while scrolling
     6. Navbar shadow
   ========================================================== */


/* ---------- 1. DARK / LIGHT THEME SWITCH ---------- */

var themeBtn = document.getElementById("themeBtn");

// Changes the text on the button: "Light" when we are in dark mode, and the opposite.
function updateThemeButton() {
    var theme = document.documentElement.getAttribute("data-theme");
    if (theme === "light") {
        themeBtn.textContent = "☾ Dark";
    } else {
        themeBtn.textContent = "☀ Light";
    }
}

themeBtn.addEventListener("click", function () {
    var current = document.documentElement.getAttribute("data-theme");
    var next = (current === "light") ? "dark" : "light";

    document.documentElement.setAttribute("data-theme", next);   // CSS reacts to this
    localStorage.setItem("fc-theme", next);                  // remember the choice
    updateThemeButton();
});

updateThemeButton();


/* ---------- 2. HERO PHOTO CHANGER ---------- */

var heroImage = document.getElementById("heroImage");
var heroName = document.getElementById("heroName");
var heroPrice = document.getElementById("heroPrice");
var thumbs = document.querySelectorAll(".thumb");
var currentThumb = 0;
var heroTimer;

// shows the thumbnail number "index" in the big photo
function showHeroPhoto(index) {
    currentThumb = index;
    var thumb = thumbs[index];

    heroImage.classList.add("fade");                      // fade out
    setTimeout(function () {
        heroImage.src = contextPath + "/" + thumb.getAttribute("data-img");
        heroName.textContent = thumb.getAttribute("data-name");
        heroPrice.textContent = thumb.getAttribute("data-price");
        heroImage.classList.remove("fade");               // fade in
    }, 250);

    for (var i = 0; i < thumbs.length; i++) {
        thumbs[i].classList.remove("active");
    }
    thumb.classList.add("active");
}

// click on a small photo -> show it in the big photo
for (var t = 0; t < thumbs.length; t++) {
    (function (index) {
        thumbs[index].addEventListener("click", function () {
            showHeroPhoto(index);
        });
    })(t);
}

// change the photo automatically every 4 seconds
function startHeroTimer() {
    heroTimer = setInterval(function () {
        showHeroPhoto((currentThumb + 1) % thumbs.length);
    }, 4000);
}
startHeroTimer();

// stop the automatic change while the mouse is on the photos
var heroPhotos = document.querySelector(".hero-photos");
heroPhotos.addEventListener("mouseenter", function () { clearInterval(heroTimer); });
heroPhotos.addEventListener("mouseleave", startHeroTimer);


/* ---------- 3. OFFER POPUP ---------- */

// Details of the three offers. Each food: [photo, name, cuisine, price]
var offers = [
    {
        title: "Flat 50% off",
        text: "On pizzas, burgers & more",
        code: "Use code FOODIE50",
        colorClass: "bg-offer-1",
        half: true,                         // true = show 50% cut price
        foods: [
            ["cheese burst pizza.jpg", "Cheese Burst Pizza", "Italian", 349],
            ["margherita pizza.jpg", "Margherita Pizza", "Italian", 299],
            ["cheeseburger.jpg", "Cheeseburger", "Fast Food", 199],
            ["tacos.jpg", "Loaded Tacos", "Mexican", 179],
            ["shawarma.jpg", "Chicken Shawarma", "Fast Food", 149],
            ["french fries.jpg", "Peri Peri Fries", "Fast Food", 119]
        ]
    },
    {
        title: "Zero delivery fee",
        text: "On orders above ₹299",
        code: "Applied automatically at checkout",
        colorClass: "bg-offer-2",
        badge: "FREE DELIVERY",
        foods: [
            ["chicken biryani.jpg", "Chicken Biryani", "Indian", 329],
            ["butter chicken naan.jpg", "Butter Chicken & Naan", "Indian", 349],
            ["mutton korma -seekh kebab.jpg", "Mutton Korma & Seekh Kebab", "Indian", 399],
            ["Indian thali.jpg", "Royal Indian Thali", "Indian", 319],
            ["tandoori chicken.jpg", "Tandoori Chicken", "Indian", 359],
            ["Kerala fish curry appam.jpg", "Kerala Fish Curry Appam", "Indian", 339]
        ]
    },
    {
        title: "Sweet tooth deals",
        text: "Desserts & shakes from ₹99",
        code: "Special prices, no code needed",
        colorClass: "bg-offer-3",
        badge: "SWEET DEAL",
        foods: [
            ["chocolate brownie.jpg", "Chocolate Brownie", "Desserts", 99],
            ["ice cream scoops.jpg", "Ice Cream Scoops", "Desserts", 119],
            ["waffles.jpg", "Belgian Waffles", "Desserts", 149],
            ["cake slice.jpg", "Cake Slice", "Desserts", 129],
            ["assorted desserts.jpg", "Dessert Platter", "Desserts", 199],
            ["bubble tea.jpg", "Bubble Tea", "Beverages", 129]
        ]
    }
];

var modal = document.getElementById("offerModal");

// Fills the popup with the offer number "number" and opens it
function openOffer(number) {
    var offer = offers[number];

    document.getElementById("modalTitle").textContent = offer.title;
    document.getElementById("modalText").textContent = offer.text;
    document.getElementById("modalCode").textContent = offer.code;
    document.getElementById("modalHead").className = "modal-head " + offer.colorClass;

    // build one small card for every food
    var html = "";
    for (var i = 0; i < offer.foods.length; i++) {
        var food = offer.foods[i];
        var photo = contextPath + "/images/" + encodeURI(food[0]);

        var priceHtml;
        var label;
        if (offer.half) {
            priceHtml = "<b>₹" + Math.round(food[3] / 2) + "</b><s>₹" + food[3] + "</s>";
            label = "50% OFF";
        } else {
            priceHtml = "<b>₹" + food[3] + "</b>";
            label = offer.badge;
        }

        html += '<div class="food-item">' +
                    '<div class="food-item-photo"><img src="' + photo + '" alt="' + food[1] + '"><span>' + label + '</span></div>' +
                    '<div class="food-item-body">' +
                        '<h4>' + food[1] + '</h4>' +
                        '<div class="food-price">' + priceHtml + '</div>' +
                        '<button type="button" data-cuisine="' + food[2] + '">Find ' + food[2] + ' places</button>' +
                    '</div>' +
                '</div>';
    }
    document.getElementById("modalItems").innerHTML = html;

    // "Find ... places" button: close the popup and filter the restaurants
    var findButtons = document.querySelectorAll("#modalItems button");
    for (var b = 0; b < findButtons.length; b++) {
        findButtons[b].addEventListener("click", function () {
            closeOffer();
            searchInput.value = "";
            chooseCuisine(this.getAttribute("data-cuisine"));
            document.querySelector(".section-heading").scrollIntoView({ behavior: "smooth" });
        });
    }

    modal.classList.add("open");
    document.body.style.overflow = "hidden";       // stop the page behind from scrolling
}

function closeOffer() {
    modal.classList.remove("open");
    document.body.style.overflow = "";
}

// click (or press Enter) on an offer banner
var offerCards = document.querySelectorAll(".offer-card");
for (var o = 0; o < offerCards.length; o++) {
    offerCards[o].addEventListener("click", function () {
        openOffer(this.getAttribute("data-offer"));
    });
    offerCards[o].addEventListener("keydown", function (event) {
        if (event.key === "Enter") {
            openOffer(this.getAttribute("data-offer"));
        }
    });
}

document.getElementById("modalClose").addEventListener("click", closeOffer);
modal.addEventListener("click", function (event) {
    if (event.target === modal) {                  // click on the dark area outside the box
        closeOffer();
    }
});
document.addEventListener("keydown", function (event) {
    if (event.key === "Escape") {
        closeOffer();
    }
});


/* ---------- 4. CUISINE BUTTONS + SEARCH BOX ---------- */

var searchInput = document.getElementById("searchInput");
var chips = document.querySelectorAll(".chip");
var restaurantCards = document.querySelectorAll(".restaurant-card");
var emptyMessage = document.getElementById("emptyMessage");
var selectedCuisine = "All";

// Shows only the cards that match the selected cuisine AND the search word
function filterRestaurants() {
    var searchWord = searchInput.value.toLowerCase().trim();
    var cuisine = selectedCuisine.toLowerCase();
    var visibleCount = 0;

    for (var i = 0; i < restaurantCards.length; i++) {
        var card = restaurantCards[i];
        var cardName = card.getAttribute("data-name").toLowerCase();
        var cardCuisine = card.getAttribute("data-cuisine").toLowerCase();

        var cuisineMatches = (cuisine === "all") || (cardCuisine.indexOf(cuisine) !== -1);
        var searchMatches = (searchWord === "") || (cardName.indexOf(searchWord) !== -1) || (cardCuisine.indexOf(searchWord) !== -1);

        if (cuisineMatches && searchMatches) {
            card.classList.remove("hidden");
            visibleCount++;
        } else {
            card.classList.add("hidden");
        }
    }

    // show the "No restaurants found" message when nothing matches
    if (visibleCount === 0) {
        emptyMessage.classList.add("show");
    } else {
        emptyMessage.classList.remove("show");
    }
}

// Highlights the chosen cuisine button and filters the cards
function chooseCuisine(cuisine) {
    selectedCuisine = cuisine;
    for (var i = 0; i < chips.length; i++) {
        if (chips[i].getAttribute("data-cuisine") === cuisine) {
            chips[i].classList.add("active");
        } else {
            chips[i].classList.remove("active");
        }
    }
    filterRestaurants();
}

for (var c = 0; c < chips.length; c++) {
    chips[c].addEventListener("click", function () {
        searchInput.value = "";
        chooseCuisine(this.getAttribute("data-cuisine"));
    });
}

// filter again after every key typed in the search box
searchInput.addEventListener("input", filterRestaurants);


/* ---------- 5. CARDS SLIDE UP WHILE SCROLLING ---------- */

var revealCards = document.querySelectorAll(".reveal");

if ("IntersectionObserver" in window) {
    // IntersectionObserver tells us when an element comes into the screen
    var observer = new IntersectionObserver(function (entries) {
        for (var i = 0; i < entries.length; i++) {
            if (entries[i].isIntersecting) {
                entries[i].target.classList.add("show");
                observer.unobserve(entries[i].target);     // animate only once
            }
        }
    }, { threshold: 0.08 });

    for (var r = 0; r < revealCards.length; r++) {
        observer.observe(revealCards[r]);
    }
} else {
    // very old browser: just show everything
    for (var k = 0; k < revealCards.length; k++) {
        revealCards[k].classList.add("show");
    }
}


/* ---------- 6. NAVBAR SHADOW ---------- */

var navbar = document.getElementById("navbar");

window.addEventListener("scroll", function () {
    if (window.scrollY > 10) {
        navbar.classList.add("scrolled");
    } else {
        navbar.classList.remove("scrolled");
    }
});