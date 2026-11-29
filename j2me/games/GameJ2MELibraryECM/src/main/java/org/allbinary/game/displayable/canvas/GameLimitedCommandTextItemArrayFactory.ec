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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommandTextItemArrayFactory"
import "LimitCommandsVisitor"

public class GameLimitedCommandTextItemArrayFactory : JObject
{
public:
   CommandTextItemArrayFactory commandTextItemArrayFactory;

   void jfields_GameLimitedCommandTextItemArrayFactory()
   {
    this.commandTextItemArrayFactory = (CommandTextItemArrayFactory { }).jinit_CommandTextItemArrayFactory_1((LimitCommandsVisitor { }).jinit_LimitCommandsVisitor_0());
   }

   GameLimitedCommandTextItemArrayFactory jinit_GameLimitedCommandTextItemArrayFactory_0()
   {
      jinit_JObject_0();
      jfields_GameLimitedCommandTextItemArrayFactory();
      return this;
   }
   virtual CommandTextItemArrayFactory getCommandTextItemArrayFactory()
   {
        return this.commandTextItemArrayFactory;
   }
};

GameLimitedCommandTextItemArrayFactory GameLimitedCommandTextItemArrayFactory_instance;

void GameLimitedCommandTextItemArrayFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameLimitedCommandTextItemArrayFactory_instance = (GameLimitedCommandTextItemArrayFactory { }).jinit_GameLimitedCommandTextItemArrayFactory_0();
}

GameLimitedCommandTextItemArrayFactory GameLimitedCommandTextItemArrayFactory_getInstance()
{
        return (GameLimitedCommandTextItemArrayFactory_jclinit(), GameLimitedCommandTextItemArrayFactory_instance);
}


