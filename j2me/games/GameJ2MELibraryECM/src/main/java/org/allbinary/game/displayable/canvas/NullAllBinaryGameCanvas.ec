/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "AllBinaryGameCanvasInterface"
import "AllBinaryGameLayerManager"
import "Command"
import "CommandListener"

public class NullAllBinaryGameCanvas : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AllBinaryGameCanvasInterface") || !strcmp(jname, "DisplayableInterface") || JObject::jimplements(jname);
   }

   NullAllBinaryGameCanvas jinit_NullAllBinaryGameCanvas_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual AllBinaryGameLayerManager getLayerManager()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void addCommand(Command cmd)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getHeight()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getWidth()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void removeCommand(Command cmd)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setCommandListener(JObject l)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

NullAllBinaryGameCanvas NullAllBinaryGameCanvas_NULL_ALLBINARY_GAME_CANVAS;

void NullAllBinaryGameCanvas_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullAllBinaryGameCanvas_NULL_ALLBINARY_GAME_CANVAS = (NullAllBinaryGameCanvas { }).jinit_NullAllBinaryGameCanvas_0();
}


