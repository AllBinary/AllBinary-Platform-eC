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
// package org.allbinary.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameCommandsFactory"
import "AppletUtil"
import "J2MEUtil"
import "MyCanvas"

public class CustomGameMenuUtil : JObject
{
public:

   CustomGameMenuUtil jinit_CustomGameMenuUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void CustomGameMenuUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void CustomGameMenuUtil_add(MyCanvas canvas)
{
        GameCommandsFactory gameCommandsFactory;
        gameCommandsFactory = GameCommandsFactory_getInstance();
        if (AppletUtil_isAppletLoader(canvas)) {
        } else if (J2MEUtil_isHTML()) {
        } else {
            canvas.addCommand_1_Command(gameCommandsFactory.EXIT_COMMAND);
        }
}


