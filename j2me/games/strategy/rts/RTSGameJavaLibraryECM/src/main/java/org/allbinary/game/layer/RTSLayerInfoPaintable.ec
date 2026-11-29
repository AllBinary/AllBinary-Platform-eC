/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InitUpdatePaintable"
import "NullInitUpdatePaintable"
import "Graphics"
import "SelectionHudPaintable"

public class RTSLayerInfoPaintable : InitUpdatePaintable
{
public:
   InitUpdatePaintable initUpdatePaintable;

   void jfields_RTSLayerInfoPaintable()
   {
    this.initUpdatePaintable = NullInitUpdatePaintable_getInstance();
   }
   RTSLayerInfoPaintable jinit_RTSLayerInfoPaintable_0()
   {
      jinit_InitUpdatePaintable_0();
      jfields_RTSLayerInfoPaintable();
      {
      }
      return this;
   }
   virtual void update()
   {
        this.initUpdatePaintable.update();
   }
   virtual void paint(Graphics graphics)
   {
        this.initUpdatePaintable.paint(graphics);
   }
   virtual void updateRTSLayerInfoInit(InitUpdatePaintable hudPaintable)
   {
        this.initUpdatePaintable = hudPaintable;
   }
   virtual void updateRTSLayerInfoSelection(SelectionHudPaintable hudPaintable)
   {
        hudPaintable.updateSelectionInfo();
        this.initUpdatePaintable = hudPaintable;
   }
};


void RTSLayerInfoPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


