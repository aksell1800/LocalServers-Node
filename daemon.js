// LocalServers Node daemon. It is the same engine as the main panel, started in node mode:
// no accounts and no web interface, only an API that the main panel controls with a secret token.
process.env.LS_NODE = '1';
require('./server.js');
