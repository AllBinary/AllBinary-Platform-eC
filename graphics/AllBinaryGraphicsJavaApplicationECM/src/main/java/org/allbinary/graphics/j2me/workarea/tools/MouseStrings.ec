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
// package org.allbinary.graphics.j2me.workarea.tools
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonSeps"

public class MouseStrings : JObject
{
public:
   JString MOUSE_PRESSED;
   JString MOUSE_RELEASED;
   JString MOUSE_CLICKED;
   JString MOUSE_DRAGGED;
   JString MOUSE_MOVED;
   JString MOUSE_PRESSED_LABEL;
   JString MOUSE_RELEASED_LABEL;
   JString MOUSE_CLICKED_LABEL;
   JString MOUSE_DRAGGED_LABEL;
   JString MOUSE_MOVED_LABEL;

   void jfields_MouseStrings()
   {
      CommonSeps jtemp1;
      CommonSeps jtemp2;
      CommonSeps jtemp3;
      CommonSeps jtemp4;
      CommonSeps jtemp5;
    this.MOUSE_PRESSED = JR_lit("mousePressed");
    this.MOUSE_RELEASED = JR_lit("mouseReleased");
    this.MOUSE_CLICKED = JR_lit("mouseClicked");
    this.MOUSE_DRAGGED = JR_lit("mouseDragged");
    this.MOUSE_MOVED = JR_lit("mouseMoved");
    jtemp1 = CommonSeps_getInstance();
    this.MOUSE_PRESSED_LABEL = JR_concat(JR_ofString(JR_lit("MousePressed")), JR_ofString(jtemp1.COLON_SEP));
    jtemp2 = CommonSeps_getInstance();
    this.MOUSE_RELEASED_LABEL = JR_concat(JR_ofString(JR_lit("MouseReleased")), JR_ofString(jtemp2.COLON_SEP));
    jtemp3 = CommonSeps_getInstance();
    this.MOUSE_CLICKED_LABEL = JR_concat(JR_ofString(JR_lit("MouseClicked")), JR_ofString(jtemp3.COLON_SEP));
    jtemp4 = CommonSeps_getInstance();
    this.MOUSE_DRAGGED_LABEL = JR_concat(JR_ofString(JR_lit("MouseDragged")), JR_ofString(jtemp4.COLON_SEP));
    jtemp5 = CommonSeps_getInstance();
    this.MOUSE_MOVED_LABEL = JR_concat(JR_ofString(JR_lit("MouseMoved")), JR_ofString(jtemp5.COLON_SEP));
   }

   MouseStrings jinit_MouseStrings_0()
   {
      jinit_JObject_0();
      jfields_MouseStrings();
      return this;
   }
};

MouseStrings MouseStrings_instance;

void MouseStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MouseStrings_instance = (MouseStrings { }).jinit_MouseStrings_0();
}

MouseStrings MouseStrings_getInstance()
{
        return (MouseStrings_jclinit(), MouseStrings_instance);
}


