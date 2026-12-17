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
import "DemoCanvas"
import "ProgressCanvasFactory"
import "ProgressCanvas"
import "PaintableInterface"
import "PaintableComposite"

public class DemoCanvasProgressUtil : JObject
{
public:

   DemoCanvasProgressUtil jinit_DemoCanvasProgressUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void DemoCanvasProgressUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void DemoCanvasProgressUtil_showProgress(DemoCanvas demoCanvas)
{
        DemoCanvasProgressUtil_showProgressOptionallyInTheBackground(demoCanvas, false);
}

void DemoCanvasProgressUtil_showProgressOptionallyInTheBackground(DemoCanvas demoCanvas, bool background)
{
        ProgressCanvas progressCanvas;
        JObject * paintableArray;
        progressCanvas = ProgressCanvasFactory_getInstance();
        progressCanvas.startBackground(background);
        paintableArray = ((JObject *) JR_newArray(sizeof(JObject), 2));
        paintableArray[JR_index((void *)(paintableArray), 0)] = progressCanvas;
        paintableArray[JR_index((void *)(paintableArray), 1)] = demoCanvas.getDefaultPaintableInterface();
        demoCanvas.setDefaultPaintableInterface((PaintableComposite { }).jinit_PaintableComposite_1((void *)(paintableArray)));
        demoCanvas.setPaintableInterface(demoCanvas.getDefaultPaintableInterface());
}


