const form = document.getElementById("formEmpleado");
const listaEmpleados = document.getElementById("listaEmpleados");
const listaEmpActivos = document.getElementById("listaEmpActivos");
const listaEmpInactivos = document.getElementById("listaEmpInactivos");
const resultadoAPI = document.getElementById("resultadoAPI");

let empleados = [];

consumirAPI();

form.addEventListener("submit", function(e) {
   e.preventDefault();

   const nombre = document.getElementById("nombre").value;
   const apellido = document.getElementById("apellido").value;
   const estado = document.getElementById("estado").value;

   empleados.push({ nombre, apellido, estado });
   render();

   form.reset();
});

function render() {
   listaEmpleados.innerHTML = "";
   listaEmpActivos.innerHTML = "";
   listaEmpInactivos.innerHTML = "";

   empleados.forEach(emp => {
      const nombreCompleto = `${emp.nombre} ${emp.apellido}`;

      // CREA LISTA DE TODOS, LE PONE COMO VALOR EL NOMBRE COMPLETO Y AGREGA AL UL DE TODOS
      const listaTodos = document.createElement("li");
      listaTodos.textContent = `${nombreCompleto} - ${emp.estado}`;
      listaEmpleados.appendChild(listaTodos);

      // CREA LISTA Y LE PONE COMO VALOR EL NOMBRE COMPLETO
      const li = document.createElement("li");
      li.textContent = nombreCompleto;

      // EVALUA A QUE UL AGREGAR LA LI SEGUN EL ESTADO
      if (emp.estado === "Activo") {
         listaEmpActivos.appendChild(li);
      } else {
         listaEmpInactivos.appendChild(li);
      }
   });
}

function consumirAPI() {
   fetch("https://svct.cartasur.com.ar/api/dummy")
   .then(response => response.text())
   .then(data => {
      resultadoAPI.innerHTML = `<p>${data}</p>`;
   })
   .catch(error => {
      resultadoAPI.textContent = "Error al consumir API";
      console.error(error);
   })
}