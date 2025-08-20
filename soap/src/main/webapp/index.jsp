<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Test Services SOAP - Gestion Paramétrages</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background-color: #f5f5f5; }
        .container { max-width: 1200px; margin: 0 auto; }
        h1 { color: #2c3e50; text-align: center; margin-bottom: 30px; }
        .test-section { 
            background: white; 
            padding: 20px; 
            margin: 20px 0; 
            border-radius: 8px; 
            box-shadow: 0 2px 4px rgba(0,0,0,0.1); 
        }
        .test-section h2 { color: #34495e; margin-top: 0; }
        button { 
            background: #3498db; 
            color: white; 
            border: none; 
            padding: 10px 20px; 
            margin: 5px; 
            border-radius: 4px; 
            cursor: pointer; 
            font-size: 14px;
        }
        button:hover { background: #2980b9; }
        button.delete { background: #e74c3c; }
        button.delete:hover { background: #c0392b; }
        button.create { background: #27ae60; }
        button.create:hover { background: #229954; }
        .response { 
            margin-top: 15px; 
            padding: 15px; 
            background: #ecf0f1; 
            border-radius: 4px; 
            border-left: 4px solid #3498db;
            max-height: 400px;
            overflow-y: auto;
        }
        .response.error { 
            background: #fadbd8; 
            border-left-color: #e74c3c; 
        }
        .response.success { 
            background: #d5f4e6; 
            border-left-color: #27ae60; 
        }
        .response pre { 
            margin: 0; 
            white-space: pre-wrap; 
            word-wrap: break-word; 
            font-family: 'Courier New', monospace;
            font-size: 12px;
        }
        .input-group { 
            margin: 10px 0; 
        }
        .input-group label { 
            display: block; 
            margin-bottom: 5px; 
            font-weight: bold; 
        }
        .input-group input { 
            width: 200px; 
            padding: 8px; 
            border: 1px solid #bdc3c7; 
            border-radius: 4px; 
        }
        code { 
            background: #f8f9fa; 
            padding: 2px 6px; 
            border-radius: 3px; 
            font-family: 'Courier New', monospace; 
        }
        .status { font-weight: bold; margin-bottom: 10px; }
        .loading { color: #f39c12; }
        .wsdl-link { color: #3498db; text-decoration: none; font-weight: bold; }
        .wsdl-link:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🧪 Test Services SOAP - Gestion Paramétrages</h1>
        
        <div class="test-section">
            <h2>📊 Service Secteurs</h2>
            <p><strong>Endpoint:</strong> <%= request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + request.getContextPath() %>/services/SectorService</p>
            <p><strong>WSDL:</strong> <a href="<%= request.getContextPath() %>/services/SectorService?wsdl" class="wsdl-link" target="_blank">SectorService?wsdl</a></p>
            
            <button onclick="testIndexSectors()">🔍 Lister les Secteurs</button>
            
            <div class="input-group">
                <label for="sector-name">Nom du secteur à créer:</label>
                <input type="text" id="sector-name" placeholder="Ex: Nouveau Secteur" value="Test JSP">
                <button class="create" onclick="testCreateSector()">➕ Créer un Secteur</button>
            </div>
            
            <div class="input-group">
                <label for="sector-id-delete">ID du secteur à supprimer:</label>
                <input type="number" id="sector-id-delete" placeholder="Ex: 12" value="12">
                <button class="delete" onclick="testDeleteSector()">🗑️ Supprimer Secteur</button>
            </div>
            
            <div id="sectors-response" class="response" style="display:none;"></div>
        </div>

        <div class="test-section">
            <h2>📚 Service Niveaux</h2>
            <p><strong>Endpoint:</strong> <%= request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + request.getContextPath() %>/services/LevelsService</p>
            <p><strong>WSDL:</strong> <a href="<%= request.getContextPath() %>/services/LevelsService?wsdl" class="wsdl-link" target="_blank">LevelsService?wsdl</a></p>
            
            <button onclick="testIndexLevels()">🔍 Lister les Niveaux</button>
            
            <div class="input-group">
                <label for="level-id-delete">ID du niveau à supprimer:</label>
                <input type="number" id="level-id-delete" placeholder="Ex: 8" value="8">
                <button class="delete" onclick="testDeleteLevel()">🗑️ Supprimer Niveau</button>
            </div>
            
            <div id="levels-response" class="response" style="display:none;"></div>
        </div>

        <div class="test-section">
            <h2>📝 Instructions SoapUI</h2>
            <p><strong>Note:</strong> Si SoapUI affiche "missing raw response data", utilisez cette interface JSP qui fonctionne parfaitement !</p>
            <ol>
                <li><strong>WSDL URLs :</strong> 
                    <ul>
                        <li><code><%= request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + request.getContextPath() %>/services/SectorService?wsdl</code></li>
                        <li><code><%= request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + request.getContextPath() %>/services/LevelsService?wsdl</code></li>
                    </ul>
                </li>
                <li><strong>Configuration SoapUI :</strong> Proxy désactivé, Socket timeout: 60000</li>
                <li><strong>Alternative recommandée :</strong> Utilisez cette interface JSP pour tester vos services SOAP</li>
            </ol>
        </div>
        
        <div class="test-section">
            <h2>🔧 Architecture JEE</h2>
            <ul>
                <li><strong>Serveur:</strong> <%= application.getServerInfo() %></li>
                <li><strong>Context Path:</strong> <%= request.getContextPath() %></li>
                <li><strong>Session ID:</strong> <%= session.getId() %></li>
                <li><strong>Entités:</strong> Sectors (id, name) ↔ Levels (id, levelName, description)</li>
                <li><strong>Technologies:</strong> JAX-WS, JPA, MySQL, Docker</li>
            </ul>
        </div>
    </div>

    <script>
        // Utilisation des variables JSP pour construire les URLs dynamiquement
        const baseUrl = '<%= request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + request.getContextPath() %>';
        
        function showLoading(elementId) {
            const element = document.getElementById(elementId);
            element.style.display = 'block';
            element.className = 'response loading';
            element.innerHTML = '<div class="status">⏳ Chargement en cours...</div>';
        }

        function showResponse(elementId, status, content, isError = false) {
            const element = document.getElementById(elementId);
            element.style.display = 'block';
            element.className = isError ? 'response error' : 'response success';
            
            const statusText = isError ? '❌ Erreur' : '✅ Succès';
            const statusDiv = `<div class="status">${statusText} - Status: ${status}</div>`;
            
            element.innerHTML = statusDiv + '<pre>' + content + '</pre>';
        }

        function showError(elementId, message) {
            const element = document.getElementById(elementId);
            element.style.display = 'block';
            element.className = 'response error';
            element.innerHTML = '<div class="status">❌ Erreur</div><pre>' + message + '</pre>';
        }

        async function makeSOAPRequest(serviceName, soapBody, responseElementId) {
            const url = baseUrl + '/services/' + serviceName;
            const soapRequest = `<?xml version="1.0" encoding="UTF-8"?>
<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:soap="http://soap.gestionparametrages.com/">
   <soapenv:Header/>
   <soapenv:Body>
      ${soapBody}
   </soapenv:Body>
</soapenv:Envelope>`;

            showLoading(responseElementId);

            try {
                console.log('Sending SOAP request to:', url);
                console.log('SOAP Body:', soapRequest);

                const response = await fetch(url, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'text/xml; charset=utf-8',
                        'SOAPAction': ''
                    },
                    body: soapRequest
                });

                console.log('Response status:', response.status);
                const result = await response.text();
                console.log('Response body:', result);

                if (response.ok) {
                    showResponse(responseElementId, response.status, result, false);
                } else {
                    showResponse(responseElementId, response.status, result, true);
                }
            } catch (error) {
                console.error('Fetch error:', error);
                showError(responseElementId, 'Erreur de connexion: ' + error.message);
            }
        }

        // Utilisation de la structure SOAP exacte qui fonctionne avec cURL
        async function testIndexSectors() {
            const url = baseUrl + '/services/SectorService';
            const soapRequest = `<?xml version="1.0" encoding="UTF-8"?>
<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:soap="http://soap.gestionparametrages.com/">
   <soapenv:Header/>
   <soapenv:Body>
      <soap:indexSectors/>
   </soapenv:Body>
</soapenv:Envelope>`;
            await makeDirectSOAPRequest(url, soapRequest, 'sectors-response');
        }

        async function testCreateSector() {
            const sectorName = document.getElementById('sector-name').value;
            if (!sectorName.trim()) {
                showError('sectors-response', 'Veuillez saisir un nom de secteur');
                return;
            }
            const url = baseUrl + '/services/SectorService';
            const soapRequest = `<?xml version="1.0" encoding="UTF-8"?>
<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:soap="http://soap.gestionparametrages.com/">
   <soapenv:Header/>
   <soapenv:Body>
      <soap:createSector>
         <name>${sectorName}</name>
      </soap:createSector>
   </soapenv:Body>
</soapenv:Envelope>`;
            await makeDirectSOAPRequest(url, soapRequest, 'sectors-response');
        }

        async function testDeleteSector() {
            const sectorId = document.getElementById('sector-id-delete').value;
            if (!sectorId) {
                showError('sectors-response', 'Veuillez saisir un ID de secteur');
                return;
            }
            
            // Debug: afficher l'ID et son type
            console.log('DEBUG - sectorId:', sectorId, 'type:', typeof sectorId);
            
            const url = baseUrl + '/services/SectorService';
            const soapRequest = `<?xml version="1.0" encoding="UTF-8"?>
<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:soap="http://soap.gestionparametrages.com/">
   <soapenv:Header/>
   <soapenv:Body>
      <soap:deleteSector>
         <id>${sectorId}</id>
      </soap:deleteSector>
   </soapenv:Body>
</soapenv:Envelope>`;
            
            console.log('DEBUG - SOAP Request:', soapRequest);
            await makeDirectSOAPRequest(url, soapRequest, 'sectors-response');
        }

        async function testIndexLevels() {
            const url = baseUrl + '/services/LevelsService';
            const soapRequest = `<?xml version="1.0" encoding="UTF-8"?>
<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:soap="http://soap.gestionparametrages.com/">
   <soapenv:Header/>
   <soapenv:Body>
      <soap:indexLevels/>
   </soapenv:Body>
</soapenv:Envelope>`;
            await makeDirectSOAPRequest(url, soapRequest, 'levels-response');
        }

        async function testDeleteLevel() {
            const levelId = document.getElementById('level-id-delete').value;
            if (!levelId) {
                showError('levels-response', 'Veuillez saisir un ID de niveau');
                return;
            }
            
            // Debug: afficher l'ID et son type
            console.log('DEBUG - levelId:', levelId, 'type:', typeof levelId);
            
            const url = baseUrl + '/services/LevelsService';
            const soapRequest = `<?xml version="1.0" encoding="UTF-8"?>
<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:soap="http://soap.gestionparametrages.com/">
   <soapenv:Header/>
   <soapenv:Body>
      <soap:deleteLevel>
         <id>${levelId}</id>
      </soap:deleteLevel>
   </soapenv:Body>
</soapenv:Envelope>`;
            
            console.log('DEBUG - SOAP Request:', soapRequest);
            await makeDirectSOAPRequest(url, soapRequest, 'levels-response');
        }

        // Fonction simplifiée qui utilise exactement la même structure que cURL
        async function makeDirectSOAPRequest(url, soapRequest, responseElementId) {
            showLoading(responseElementId);

            try {
                console.log('Sending SOAP request to:', url);
                console.log('SOAP Body:', soapRequest);

                const response = await fetch(url, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'text/xml; charset=utf-8',
                        'SOAPAction': ''
                    },
                    body: soapRequest
                });

                console.log('Response status:', response.status);
                const result = await response.text();
                console.log('Response body:', result);

                if (response.ok) {
                    showResponse(responseElementId, response.status, result, false);
                } else {
                    showResponse(responseElementId, response.status, result, true);
                }
            } catch (error) {
                console.error('Fetch error:', error);
                showError(responseElementId, 'Erreur de connexion: ' + error.message);
            }
        }
    </script>
</body>
</html>
