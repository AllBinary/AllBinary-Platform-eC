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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameInputStrings"
import "Canvas"

public class InputProcessor : JObject
{
public:
   GameInputStrings gameInputStrings;

   void jfields_InputProcessor()
   {
    this.gameInputStrings = GameInputStrings_getInstance();
   }

   InputProcessor jinit_InputProcessor_0()
   {
      jinit_JObject_0();
      jfields_InputProcessor();
      return this;
   }
   virtual void keyPressedByDevice(int keyCode, int deviceId)
   {
   }
   virtual void keyReleasedByDevice(Canvas canvas, int keyCode, int deviceId)
   {
   }
};


void InputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


