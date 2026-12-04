(function () {
    'use strict';

    angular.module('rutasTuristicasApp', [])
        .controller('RutasTuristicasControlador', ['$scope', '$http', function ($scope, $http) {
            var api = '/api';

            $scope.ciudades = [];
            $scope.tipos = [];
            $scope.rutas = [];
            $scope.paradas = [];

            $scope.ciudadSeleccionada = null;
            $scope.rutaSeleccionada = null;

            $scope.cargandoCiudades = false;
            $scope.cargandoRutas = false;
            $scope.cargandoParadas = false;
            $scope.guardandoRuta = false;
            $scope.guardandoParada = false;

            $scope.mostrarFormularioRuta = false;
            $scope.modoEdicionRuta = false;
            $scope.mostrarFormularioParada = false;
            $scope.modoEdicionParada = false;

            $scope.formRuta = {};
            $scope.formParada = {};
            $scope.error = '';
            $scope.mensaje = '';

            function mostrarError(error) {
                if (error && error.data && error.data.message) {
                    $scope.error = error.data.message;
                } else if (error && typeof error.data === 'string' && error.data.trim()) {
                    $scope.error = error.data;
                } else if (error && error.status === 0) {
                    $scope.error = 'No fue posible conectar con la API. Verifique que Spring Boot esté en ejecución.';
                } else if (error && error.status) {
                    $scope.error = 'La solicitud no pudo completarse (HTTP ' + error.status + ').';
                } else {
                    $scope.error = 'Ocurrió un error al comunicarse con la API.';
                }
                $scope.mensaje = '';
            }

            function mostrarMensaje(texto) {
                $scope.mensaje = texto;
                $scope.error = '';
            }

            function limpiarMensajes() {
                $scope.error = '';
                $scope.mensaje = '';
            }

            function cargarCiudades() {
                $scope.cargandoCiudades = true;
                $http.get(api + '/ciudades/').then(function (respuesta) {
                    $scope.ciudades = respuesta.data || [];
                }).catch(mostrarError).finally(function () {
                    $scope.cargandoCiudades = false;
                });
            }

            function cargarTipos() {
                $http.get(api + '/tipos/').then(function (respuesta) {
                    $scope.tipos = respuesta.data || [];
                }).catch(mostrarError);
            }

            function cargarRutas(idRutaSeleccionada) {
                if (!$scope.ciudadSeleccionada) {
                    $scope.rutas = [];
                    return;
                }

                $scope.cargandoRutas = true;
                $http.get(api + '/rutas/ciudad/' + $scope.ciudadSeleccionada.id).then(function (respuesta) {
                    $scope.rutas = respuesta.data || [];
                    if (idRutaSeleccionada) {
                        var rutaEncontrada = $scope.rutas.find(function (ruta) {
                            return ruta.id === idRutaSeleccionada;
                        });
                        if (rutaEncontrada) {
                            $scope.seleccionarRuta(rutaEncontrada);
                        }
                    }
                }).catch(mostrarError).finally(function () {
                    $scope.cargandoRutas = false;
                });
            }

            function cargarParadas(idRuta) {
                $scope.cargandoParadas = true;
                $http.get(api + '/paradas/ruta/' + idRuta).then(function (respuesta) {
                    // La API entrega las paradas ordenadas por el campo "orden".
                    $scope.paradas = respuesta.data || [];
                }).catch(mostrarError).finally(function () {
                    $scope.cargandoParadas = false;
                });
            }

            $scope.seleccionarCiudad = function (ciudad) {
                limpiarMensajes();
                $scope.ciudadSeleccionada = ciudad;
                $scope.rutaSeleccionada = null;
                $scope.rutas = [];
                $scope.paradas = [];
                $scope.cancelarFormularioRuta();
                $scope.cancelarFormularioParada();
                cargarRutas();
            };

            $scope.seleccionarRuta = function (ruta) {
                limpiarMensajes();
                $scope.rutaSeleccionada = ruta;
                $scope.paradas = [];
                $scope.cancelarFormularioParada();
                cargarParadas(ruta.id);
            };

            $scope.nuevaRuta = function () {
                limpiarMensajes();
                $scope.modoEdicionRuta = false;
                $scope.formRuta = { nombre: '', tipoId: null, descripcion: '' };
                $scope.mostrarFormularioRuta = true;
            };

            $scope.editarRuta = function (ruta) {
                limpiarMensajes();
                $scope.modoEdicionRuta = true;
                $scope.formRuta = {
                    id: ruta.id,
                    nombre: ruta.nombre,
                    tipoId: ruta.tipo ? ruta.tipo.id : null,
                    descripcion: ruta.descripcion || ''
                };
                $scope.mostrarFormularioRuta = true;
            };

            $scope.cancelarFormularioRuta = function () {
                $scope.mostrarFormularioRuta = false;
                $scope.modoEdicionRuta = false;
                $scope.formRuta = {};
            };

            $scope.guardarRuta = function () {
                if (($scope.formularioRuta && $scope.formularioRuta.$invalid) ||
                    !$scope.ciudadSeleccionada || !$scope.formRuta.nombre || !$scope.formRuta.tipoId) {
                    return;
                }

                limpiarMensajes();
                $scope.guardandoRuta = true;
                var editando = $scope.modoEdicionRuta;
                var datos = {
                    id: editando ? $scope.formRuta.id : 0,
                    nombre: $scope.formRuta.nombre.trim(),
                    tipo: { id: Number($scope.formRuta.tipoId) },
                    ciudad: { id: $scope.ciudadSeleccionada.id },
                    descripcion: $scope.formRuta.descripcion || ''
                };
                var solicitud = editando
                    ? $http.put(api + '/rutas/', datos)
                    : $http.post(api + '/rutas/', datos);

                solicitud.then(function (respuesta) {
                    var idGuardado = respuesta.data.id;
                    $scope.cancelarFormularioRuta();
                    mostrarMensaje(editando ? 'La ruta se modificó correctamente.' : 'La ruta se agregó correctamente.');
                    cargarRutas(idGuardado);
                }).catch(mostrarError).finally(function () {
                    $scope.guardandoRuta = false;
                });
            };

            $scope.eliminarRuta = function (ruta) {
                if (!window.confirm('¿Desea eliminar la ruta "' + ruta.nombre + '"?')) {
                    return;
                }

                limpiarMensajes();
                $http.delete(api + '/rutas/' + ruta.id).then(function (respuesta) {
                    if (respuesta.data !== true) {
                        throw { status: 409, data: { message: 'No se pudo eliminar la ruta. Compruebe si tiene paradas asociadas.' } };
                    }
                    if ($scope.rutaSeleccionada && $scope.rutaSeleccionada.id === ruta.id) {
                        $scope.rutaSeleccionada = null;
                        $scope.paradas = [];
                        $scope.cancelarFormularioParada();
                    }
                    mostrarMensaje('La ruta se eliminó correctamente.');
                    cargarRutas();
                }).catch(mostrarError);
            };

            $scope.nuevaParada = function () {
                if (!$scope.rutaSeleccionada) {
                    return;
                }
                limpiarMensajes();
                var siguienteOrden = $scope.paradas.reduce(function (mayor, parada) {
                    return Math.max(mayor, Number(parada.orden) || 0);
                }, 0) + 1;
                $scope.modoEdicionParada = false;
                $scope.formParada = {
                    orden: siguienteOrden,
                    nombre: '',
                    latitud: null,
                    longitud: null,
                    tiempo: null,
                    descripcion: ''
                };
                $scope.mostrarFormularioParada = true;
            };

            $scope.editarParada = function (parada) {
                limpiarMensajes();
                $scope.modoEdicionParada = true;
                $scope.formParada = {
                    id: parada.id,
                    orden: parada.orden,
                    nombre: parada.nombre,
                    latitud: Number(parada.latitud),
                    longitud: Number(parada.longitud),
                    tiempo: parada.tiempo === null ? null : parada.tiempo,
                    descripcion: parada.descripcion || ''
                };
                $scope.mostrarFormularioParada = true;
            };

            $scope.cancelarFormularioParada = function () {
                $scope.mostrarFormularioParada = false;
                $scope.modoEdicionParada = false;
                $scope.formParada = {};
            };

            $scope.guardarParada = function () {
                if (($scope.formularioParada && $scope.formularioParada.$invalid) ||
                    !$scope.rutaSeleccionada || !$scope.formParada.nombre ||
                    $scope.formParada.orden === null || $scope.formParada.orden === undefined ||
                    $scope.formParada.latitud === null || $scope.formParada.latitud === undefined ||
                    $scope.formParada.longitud === null || $scope.formParada.longitud === undefined) {
                    return;
                }

                limpiarMensajes();
                $scope.guardandoParada = true;
                var editando = $scope.modoEdicionParada;
                var datos = {
                    id: editando ? $scope.formParada.id : 0,
                    orden: Number($scope.formParada.orden),
                    nombre: $scope.formParada.nombre.trim(),
                    ruta: { id: $scope.rutaSeleccionada.id },
                    latitud: Number($scope.formParada.latitud),
                    longitud: Number($scope.formParada.longitud),
                    tiempo: $scope.formParada.tiempo === null || $scope.formParada.tiempo === undefined || $scope.formParada.tiempo === ''
                        ? null : Number($scope.formParada.tiempo),
                    descripcion: $scope.formParada.descripcion || ''
                };
                var solicitud = editando
                    ? $http.put(api + '/paradas/', datos)
                    : $http.post(api + '/paradas/', datos);

                solicitud.then(function () {
                    $scope.cancelarFormularioParada();
                    mostrarMensaje(editando ? 'La parada se modificó correctamente.' : 'La parada se agregó correctamente.');
                    cargarParadas($scope.rutaSeleccionada.id);
                }).catch(mostrarError).finally(function () {
                    $scope.guardandoParada = false;
                });
            };

            $scope.eliminarParada = function (parada) {
                if (!window.confirm('¿Desea eliminar la parada "' + parada.nombre + '"?')) {
                    return;
                }

                limpiarMensajes();
                $http.delete(api + '/paradas/' + parada.id).then(function (respuesta) {
                    if (respuesta.data !== true) {
                        throw { status: 409, data: { message: 'No se pudo eliminar la parada.' } };
                    }
                    mostrarMensaje('La parada se eliminó correctamente.');
                    cargarParadas($scope.rutaSeleccionada.id);
                }).catch(mostrarError);
            };

            cargarCiudades();
            cargarTipos();
        }]);
}());
