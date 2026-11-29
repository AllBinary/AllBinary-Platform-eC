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
import "ProgressCanvasFactory"
import "ProgressCanvas"
import "HighScoreTextBox"
import "LogUtil"
import "CommonStrings"

public class SaveHighScoreRunnable : JObject
{
public:
   ProgressCanvas progressCanvas;
   bool isLast;
   HighScoreTextBox textBox;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }

   void jfields_SaveHighScoreRunnable()
   {
    this.progressCanvas = ProgressCanvasFactory_getInstance();
   }
   SaveHighScoreRunnable jinit_SaveHighScoreRunnable_2(bool isLast, HighScoreTextBox textBox)
   {
      jinit_JObject_0();
      jfields_SaveHighScoreRunnable();
      {
        this.isLast = isLast;
        this.textBox = textBox;
      }
      return this;
   }
   virtual void run()
   {
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.isLast) {
                this.textBox.submit();
            } else {
                this.textBox.saveHighScore();
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, JR_lit("run"), e);
            this.progressCanvas.end();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void SaveHighScoreRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


