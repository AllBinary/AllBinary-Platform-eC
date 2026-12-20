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
import "InitUpdatePaintable"
import "CanvasDrawLineString"
import "PreGameScrollSelectionForm"
import "DisplayInfoSingleton"
import "BasicColorFactory"
import "Graphics"

public class PreGameSelectorPaintable : InitUpdatePaintable
{
public:
   JString title;
   CanvasDrawLineString canvasDrawLineString;
   PreGameScrollSelectionForm preGameScrollSelectionForm;
   PreGameSelectorPaintable jinit_PreGameSelectorPaintable_2(JString title, PreGameScrollSelectionForm preGameScrollSelectionForm)
   {
      jinit_InitUpdatePaintable_0();
      {
        DisplayInfoSingleton displayInfo;
        this.title = title;
        displayInfo = DisplayInfoSingleton_getInstance();
        this.canvasDrawLineString = (CanvasDrawLineString { }).jinit_CanvasDrawLineString_2(displayInfo.getLastHalfWidth(), 0);
        this.preGameScrollSelectionForm = preGameScrollSelectionForm;
      }
      return this;
   }
   virtual void update()
   {
        DisplayInfoSingleton displayInfo;
        displayInfo = DisplayInfoSingleton_getInstance();
        this.canvasDrawLineString = (CanvasDrawLineString { }).jinit_CanvasDrawLineString_2(displayInfo.getLastHalfWidth(), 0);
   }
   virtual void paint(Graphics graphics)
   {
      BasicColorFactory jtemp1;
      PreGameScrollSelectionForm jtemp2;
        jtemp1 = BasicColorFactory_getInstance();
        graphics.setColor_1_int(jtemp1.WHITE.intValue());
        this.canvasDrawLineString.paint(graphics, this.title, 0);
        jtemp2 = this.getPreGameSelectionForm();
        jtemp2.paint(graphics);
   }
   virtual PreGameScrollSelectionForm getPreGameSelectionForm()
   {
        return this.preGameScrollSelectionForm;
   }
};


void PreGameSelectorPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


