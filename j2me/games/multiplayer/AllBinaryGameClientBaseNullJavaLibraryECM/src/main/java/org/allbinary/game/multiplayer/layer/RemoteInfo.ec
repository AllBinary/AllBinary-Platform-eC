/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.multiplayer.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"

public class RemoteInfo : JObject
{
public:
   RemoteInfo jinit_RemoteInfo_4(JString username, int actorSessionId, int playerInputId, int id)
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

int RemoteInfo_NEW_PLAYER_ID = 0;
RemoteInfo RemoteInfo_REMOTE_INFO;

void RemoteInfo_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StringUtil_getInstance();
    
   RemoteInfo_REMOTE_INFO = (RemoteInfo { }).jinit_RemoteInfo_4(jtemp1.EMPTY_STRING, -1, -1, RemoteInfo_NEW_PLAYER_ID);
}


