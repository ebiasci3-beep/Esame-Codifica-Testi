//FUNZIONE DI TOOGLE GLOSSARIO
function toggleGlossario(id) {
    const element = document.getElementById(id);
    
    if (element.style.display === "none" || element.style.display === "") {
        element.style.display = "block";
    } else {
        element.style.display = "none";
    }
}  

//GESTIONE BOTTONI: DIPLOMATICA & INTERPRETATIVA
$(document).ready(function(){
    
    $("#interpretativa").click(function (){
        $(this).toggleClass("active-version");
        
        if($(this).hasClass("active-version")){
            $(this).text("Torna alla Diplomatica");
            
            // NASCONDI V. DIPLOMATICA
            $(".sic-on, .orig-on, .abbr-on").hide();
            
            // MOSTRA V. INTERPRETATIVA
            $(".corr-off, .reg-off, .expan-off").show();
            
            $("#diplomatica").removeClass("active-version").text("Mostra versione diplomatica");
        } else {
            $(this).text("Mostra versione interpretativa");
            $(".sic-on, .orig-on, .abbr-on").show();
            $(".corr-off, .reg-off, .expan-off").hide();
        }
    });

    $("#diplomatica").click(function (){
        // RESET ALLA V. DIPLOMATICA
        $(".sic-on, .orig-on, .abbr-on").show();
        $(".corr-off, .reg-off, .expan-off").hide();
        $("#interpretativa").removeClass("active-version").text("Mostra versione interpretativa");
    });
});

    // APERTURA SIDEBAR FILTRI
    $(".drop-bottoni").click(function(){
        $(".contenuto-sideBar").toggleClass("mostra-filtri");
    });

    $("[class^='drop-glossario']").click(function(){
        $(this).next("div").toggleClass("mostra-contenuto-glossario");
    });

// FUNZIONE FILTRI DELLA SIDEBAR
function toggleCategoria(prefisso) {
    var elementi = document.querySelectorAll('[class^="' + prefisso + '"]');
    
    var classeOff = prefisso + "-non-evidenziato";
    var classeOn = prefisso + "-evidenziato";
    var btn_classeOff = "btn-"+ prefisso + "-non-evidenziato";
    var btn_classeOn = "btn-"+ prefisso + "-evidenziato";

    elementi.forEach(elemento => {
        if (elemento.classList.contains(classeOff)) {
            elemento.classList.replace(classeOff, classeOn);
        } else {
            elemento.classList.replace(classeOn, classeOff);
        }
    });

    const btn = document.getElementById("btn-"+prefisso);
    if (btn) {
        if (btn.classList.contains(btn_classeOff)) {
            btn.classList.replace(btn_classeOff, btn_classeOn);
        } else {
            btn.classList.replace(btn_classeOn, btn_classeOff);
        }
    }
}

//FUNZIONE DI TOOGLE CATEGORIE NEL TESTO
function toggleCategoria(tipo) {
    let classeTarget = "";
    let classeHighlight = "";

    switch(tipo) {
        case 'luoghi':
            classeTarget = ".cont-luoghi"; 
            classeHighlight = "highlight-luoghi";
            break;
        case 'persone':
            classeTarget = ".cont-pers"; 
            classeHighlight = "highlight-persone";
            break;
        case 'organizzazioni':
            classeTarget = ".cont-org"; 
            classeHighlight = "highlight-org";
            break;
        case 'titoli':
            classeTarget = ".titoli-non-evidenziato"; 
            classeHighlight = "highlight-titoli";
            break;
        case 'citazioni':
        classeTarget = ".cont-citazione"; 
        classeHighlight = "highlight-citazioni";
        break;
        case 'ruoli':
            classeTarget = ".cont-ruoli"; 
            classeHighlight = "highlight-ruoli";
            break;
        case 'appellativo':
            classeTarget = ".cont-app";
            classeHighlight = "highlight-app";
            break;
    }

    if (classeTarget !== "") {
        const elementi = document.querySelectorAll(classeTarget);
        elementi.forEach(el => {
            el.classList.toggle(classeHighlight);
        });

        let btnId = (tipo === 'appellativo') ? "btn-appe" : "btn-" + tipo;
        const btn = document.getElementById(btnId);
        if (btn) {
            btn.classList.toggle("active-filter");
        }
    }
}

window.addEventListener('load', inizializzaMonitoraggioImmagini);

function inizializzaMonitoraggioImmagini() {
    const contenitori = document.querySelectorAll('.contenitore-mappa-interattiva');
    if (contenitori.length === 0) return;

    const osservatore = new ResizeObserver(voci => {
        voci.forEach(voce => {
            const contenitore = voce.target;
            const img = contenitore.querySelector('img');
            if (!img) return;

            const larghezzaReale = img.clientWidth;
            const altezzaReale = img.clientHeight;

            const larghezzaXML = parseFloat(contenitore.getAttribute('data-xmlwidth')) || 556.4;
            const altezzaXML = parseFloat(contenitore.getAttribute('data-xmlheight')) || 830.4;

            const scalaX = larghezzaReale / larghezzaXML;
            const scalaY = altezzaReale / altezzaXML;

            const zone = contenitore.querySelectorAll('.zona-evidenziata');
            zone.forEach(zona => {
                const ulx = parseFloat(zona.getAttribute('data-ulx')) * scalaX;
                const uly = parseFloat(zona.getAttribute('data-uly')) * scalaY;
                const lrx = parseFloat(zona.getAttribute('data-lrx')) * scalaX;
                const lry = parseFloat(zona.getAttribute('data-lry')) * scalaY;

                zona.style.left = ulx + 'px';
                zona.style.top = uly + 'px';
                zona.style.width = (lrx - ulx) + 'px';
                zona.style.height = (lry - uly) + 'px';
            });
        });
    });

    contenitori.forEach(contenitore => {
        osservatore.observe(contenitore);
    });
}

function accendiZona(idZona) {
    const elementoZona = document.getElementById(idZona);
    if (elementoZona) {
        elementoZona.classList.add('attiva');
    }
}

function spegniZona(idZona) {
    const elementoZona = document.getElementById(idZona);
    if (elementoZona) {
        elementoZona.classList.remove('attiva');
    }
}

// FUNZIONE PAROLE-GLOSSARIO CHE RIPORTANO AL TESTO TRAMITE LINK
$(document).ready(function() {
    $('.link-glossario-testo').on('click', function(e) {
        var targetID = $(this).attr('href');
        var targetElement = $(targetID);

        //IMPEDISCO IL SALTO BRUSCO DEL BROWSER
        if (targetElement.length) {
            e.preventDefault(); 
            
            $('html, body').animate({
                scrollTop: targetElement.offset().top - 150
            }, 800);

            targetElement.css('background-color', '#ffff0066');
            setTimeout(function() {
                targetElement.css('background-color', 'transparent');
            }, 2000);
        }
    });
});