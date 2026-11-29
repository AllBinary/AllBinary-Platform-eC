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
// package org.allbinary.graphics.canvas.transition.progress
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "AndroidBasicTitleProgressBar"
import "StringUtil"
import "BasicColorFactory"
import "ProgressCanvas"
import "NullPaintable"
import "PaintableInterface"

public class ProgressCanvasFactory : JObject
{
public:

   ProgressCanvasFactory jinit_ProgressCanvasFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

JObject ProgressCanvasFactory_PROGRESS_FORM_SCREEN;

void ProgressCanvasFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   ProgressCanvasFactory_PROGRESS_FORM_SCREEN = jtemp1.NULL_OBJECT;
}

ProgressCanvas ProgressCanvasFactory_getInstance()
{
      NullUtil jtemp2;
      StringUtil jtemp3;
      BasicColorFactory jtemp4;
      BasicColorFactory jtemp5;
        jtemp2 = NullUtil_getInstance();
        if ((ProgressCanvasFactory_jclinit(), ProgressCanvasFactory_PROGRESS_FORM_SCREEN) == jtemp2.NULL_OBJECT) {
            jtemp3 = StringUtil_getInstance();
            jtemp4 = BasicColorFactory_getInstance();
            jtemp5 = BasicColorFactory_getInstance();
            ProgressCanvasFactory_PROGRESS_FORM_SCREEN = (AndroidBasicTitleProgressBar { }).jinit_AndroidBasicTitleProgressBar_3(jtemp3.EMPTY_STRING, jtemp4.BLACK, jtemp5.WHITE);
        }
        return ((ProgressCanvas)((ProgressCanvasFactory_jclinit(), ProgressCanvasFactory_PROGRESS_FORM_SCREEN)));
}

JObject ProgressCanvasFactory_getLazyInstance()
{
        return NullPaintable_getInstance();
}


