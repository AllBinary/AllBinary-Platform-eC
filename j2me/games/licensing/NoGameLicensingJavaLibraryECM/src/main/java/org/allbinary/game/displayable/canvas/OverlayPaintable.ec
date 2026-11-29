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
import "LogUtil"
import "CommonStrings"
import "Graphics"

public class OverlayPaintable : InitUpdatePaintable
{
public:
   LogUtil logUtil;

   void jfields_OverlayPaintable()
   {
    this.logUtil = LogUtil_getInstance();
   }
   OverlayPaintable jinit_OverlayPaintable_0()
   {
      jinit_InitUpdatePaintable_0();
      jfields_OverlayPaintable();
      {
      }
      return this;
   }
   virtual void update()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void paint(Graphics graphics)
   {
   }
};


void OverlayPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


