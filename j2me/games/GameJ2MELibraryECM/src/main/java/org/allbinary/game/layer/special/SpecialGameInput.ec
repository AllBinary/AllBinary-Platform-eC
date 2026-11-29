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
// package org.allbinary.game.layer.special
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SpecialGameInputInterface"
import "AllBinaryLayerManager"
import "GameKeyEvent"
import "Graphics"

public class SpecialGameInput : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "SpecialGameInputInterface") || !strcmp(jname, "PaintableInterface") || JObject::jimplements(jname);
   }

   SpecialGameInput jinit_SpecialGameInput_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void up()
   {
   }
   virtual void down()
   {
   }
   virtual void right()
   {
   }
   virtual void left()
   {
   }
   virtual void strafeLeft()
   {
   }
   virtual void strafeRight()
   {
   }
   virtual void fire(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
   {
   }
   virtual void special1(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
   {
   }
   virtual void special2(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
   {
   }
   virtual void special3(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
   {
   }
   virtual void special4(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
   {
   }
   virtual void special5(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
   {
   }
   virtual void paint(Graphics graphics)
   {
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
};


void SpecialGameInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


