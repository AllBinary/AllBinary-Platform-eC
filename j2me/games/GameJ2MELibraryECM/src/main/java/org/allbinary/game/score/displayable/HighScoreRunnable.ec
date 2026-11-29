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
// package org.allbinary.game.score.displayable
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ARunnable"
import "HighScoresCanvas"
import "CommonStrings"
import "LogUtil"
import "J2MEUtil"
import "StringMaker"
import "ABSystemWrapper"

public class HighScoreRunnable : ARunnable
{
public:
   HighScoresCanvas highScoresCanvas;
   HighScoreRunnable jinit_HighScoreRunnable_1(HighScoresCanvas highScoresCanvas)
   {
      jinit_ARunnable_0();
      {
        this.highScoresCanvas = highScoresCanvas;
      }
      return this;
   }
   virtual void run()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        CommonStrings commonStrings;
        LogUtil logUtil;
        HighScoresCanvas highScoresCanvas;
        commonStrings = CommonStrings_getInstance();
        logUtil = LogUtil_getInstance();
        highScoresCanvas = this.highScoresCanvas;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            bool isHTML;
            StringMaker stringMaker;
            ABSystemWrapper systemWrapper;
            int64 currentTimeMillis;
            isHTML = J2MEUtil_isHTML();
            if (!isHTML) {
                while (!highScoresCanvas.hasPainted) {
                }
                highScoresCanvas.hasPainted = false;
            }
            stringMaker = (StringMaker { }).jinit_StringMaker_0();
            systemWrapper = ABSystemWrapper_getInstance();
            currentTimeMillis = systemWrapper.currentTimeMillis();
            jtemp2 = stringMaker.append(JR_lit("HighScoresCanvas - Request repaint to be sure: "));
            jtemp1 = jtemp2.appendlong(currentTimeMillis);
            logUtil.putF(jtemp1.toString(), this, commonStrings.RUN);
            highScoresCanvas.repaintBehavior.onChangeRepaint(highScoresCanvas);
            if (!isHTML) {
                while (!highScoresCanvas.hasPainted) {
                }
            }
            stringMaker.delete_(0, stringMaker.length());
            jtemp4 = stringMaker.append(JR_lit("HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: "));
            jtemp3 = jtemp4.appendlong(currentTimeMillis);
            logUtil.putF(jtemp3.toString(), this, commonStrings.RUN);
            highScoresCanvas.executeUpdate();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void HighScoreRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


