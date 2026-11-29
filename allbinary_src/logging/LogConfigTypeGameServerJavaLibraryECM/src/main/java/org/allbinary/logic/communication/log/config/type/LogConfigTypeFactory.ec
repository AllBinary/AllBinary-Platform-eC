/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log.config.type
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogConfigType"
import "LogConfigTypes"

public class LogConfigTypeFactory : JObject
{
public:
   JString NO_DESCRIPTION;
   LogConfigType INIT_SERVER;
   LogConfigType LOBBY_SERVER;
   LogConfigType GAME_SERVER;
   LogConfigType GAME_SIMULATOR;
   LogConfigType CUSTOM_TYPES;

   void jfields_LogConfigTypeFactory()
   {
    this.NO_DESCRIPTION = JR_lit("No Description");
    this.INIT_SERVER = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Init Server"), this.NO_DESCRIPTION);
    this.LOBBY_SERVER = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Lobby Server"), this.NO_DESCRIPTION);
    this.GAME_SERVER = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Game Server"), this.NO_DESCRIPTION);
    this.GAME_SIMULATOR = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Game Simulator"), this.NO_DESCRIPTION);
    this.CUSTOM_TYPES = (LogConfigType { }).jinit_LogConfigType_2(JR_lit("Custom Types"), this.NO_DESCRIPTION);
   }
   LogConfigTypeFactory jinit_LogConfigTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_LogConfigTypeFactory();
      {
        (LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).add(this.INIT_SERVER);
      }
      return this;
   }
};

LogConfigTypeFactory LogConfigTypeFactory_instance;

void LogConfigTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LogConfigTypeFactory_instance = (LogConfigTypeFactory { }).jinit_LogConfigTypeFactory_0();
}

LogConfigTypeFactory LogConfigTypeFactory_getInstance()
{
        return (LogConfigTypeFactory_jclinit(), LogConfigTypeFactory_instance);
}


