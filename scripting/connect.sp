#include <sourcemod>
#include <steamworks>

public Plugin myinfo = 
{
	name = "Connect String Provider", 
	author = "ampere", 
	description = "Provides connect string in game chat.", 
	version = "1.0", 
	url = "github.com/maxijabase"
};

public void OnPluginStart()
{
	RegConsoleCmd("sm_connect", connect, "Provides connect string from actual game.");
}

public Action connect(int client, int args) {
	char response[128] = "\x05connect";
	char serverIp[32];
	char serverPort[32];
	char serverPassword[32];
	
	int ipaddr[4];
	if (!SteamWorks_GetPublicIP(ipaddr)) {
		ReplyToCommand(client, "Failed to get public IP address");
		return Plugin_Handled;
	}
	FormatEx(serverIp, sizeof(serverIp), "%d.%d.%d.%d", ipaddr[0], ipaddr[1], ipaddr[2], ipaddr[3]);
	
	FindConVar("hostport").GetString(serverPort, sizeof(serverPort));
	
	Format(response, sizeof(response), "%s %s:%s", response, serverIp, serverPort);
	
	FindConVar("sv_password").GetString(serverPassword, sizeof(serverPassword));
	
	if (strlen(serverPassword) > 0) {
		Format(response, sizeof(response), "%s; password %s", response, serverPassword);
	}
	
	ReplyToCommand(client, "%s", response);
	return Plugin_Handled;
}