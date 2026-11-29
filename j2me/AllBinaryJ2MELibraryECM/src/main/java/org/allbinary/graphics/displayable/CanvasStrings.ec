/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.graphics.displayable
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListUtil"
import "BasicArrayList"

public class CanvasStrings : JObject
{
public:
   JString CONSTRUCTOR;
   JString PAUSE;
   JString UN_PAUSE;
   JString SET_FULL_SCREEN_MODE;
   JString SIZE_CHANGED;
   JString SCALED_IMAGES;
   JString PAINT;
   JString ON_DISPLAY_CHANGE_EVENT;
   JString UPDATE_MEASUREMENT;
   JString FD_WIDTH;
   JString FD_HEIGHT;
   BasicArrayList EMPTY_CHILD_NAME_LIST;
   JString ABOUT;
   JString OPTIONS;
   JString FONT_ATLAS;
   JString OBJ_MODEL;
   JString MD2_MODEL;
   JString _PNG_;

   void jfields_CanvasStrings()
   {
      BasicArrayListUtil jtemp1;
    this.CONSTRUCTOR = JR_lit("MyCanvas::MyCanvas");
    this.PAUSE = JR_lit("MyCanvas::pause");
    this.UN_PAUSE = JR_lit("MyCanvas::unPause");
    this.SET_FULL_SCREEN_MODE = JR_lit("setFullScreenMode");
    this.SIZE_CHANGED = JR_lit("sizeChanged");
    this.SCALED_IMAGES = JR_lit("scaledImages");
    this.PAINT = JR_lit("paint");
    this.ON_DISPLAY_CHANGE_EVENT = JR_lit("onDisplayChangeEvent");
    this.UPDATE_MEASUREMENT = JR_lit("updateMeasurement");
    this.FD_WIDTH = JR_lit(" font/display width: ");
    this.FD_HEIGHT = JR_lit(" font/display height: ");
    jtemp1 = BasicArrayListUtil_getInstance();
    this.EMPTY_CHILD_NAME_LIST = jtemp1.getImmutableInstance();
    this.ABOUT = JR_lit("About");
    this.OPTIONS = JR_lit("Options");
    this.FONT_ATLAS = JR_lit("/font.png");
    this.OBJ_MODEL = JR_lit("_obj");
    this.MD2_MODEL = JR_lit("_md2");
    this._PNG_ = JR_lit(".png");
   }

   CanvasStrings jinit_CanvasStrings_0()
   {
      jinit_JObject_0();
      jfields_CanvasStrings();
      return this;
   }
};

CanvasStrings CanvasStrings_instance;

void CanvasStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CanvasStrings_instance = (CanvasStrings { }).jinit_CanvasStrings_0();
}

CanvasStrings CanvasStrings_getInstance()
{
        return (CanvasStrings_jclinit(), CanvasStrings_instance);
}


