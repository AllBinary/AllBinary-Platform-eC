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
// package org.allbinary.input.automation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "HelpSet"
import "Point"
import "PointHelper"
import "Rectangle"

public class AbstractInputRobot : JObject
{
public:
   LogUtil logUtil;
   HelpSet helpSet;

   void jfields_AbstractInputRobot()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AbstractInputRobot jinit_AbstractInputRobot_1(HelpSet helpSet)
   {
      jinit_JObject_0();
      jfields_AbstractInputRobot();
      {
        this.setHelpSet(helpSet);
      }
      return this;
   }
   virtual HelpSet getHelpSet()
   {
        return this.helpSet;
   }
   virtual void mouseMove_1(Point point)
   {
        this.mouseMove_2(point.x, point.y);
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Moved Mouse To: x: ")), JR_ofInt(point.x))), JR_ofString(JR_lit(" y: ")))), JR_ofInt(point.y)), this, JR_lit("moveMouse"));
   }
   virtual void mouseMoveToTarget_3(Rectangle rectangle, Integer x, Integer y)
   {
        Point point;
        point = PointHelper_getCenterPoint(rectangle);
        this.mouseMove_2(point.x + x, point.y + y);
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Moved Mouse To: x: ")), JR_ofInt(point.x))), JR_ofString(JR_lit(" y: ")))), JR_ofInt(point.y))), JR_ofString(JR_lit(" in the middle of: ")))), JR_ofObject(rectangle)), this, JR_lit("moveMouseToTarget"));
   }
   virtual void mouseMoveToTarget_1(Rectangle rectangle)
   {
        this.mouseMoveToTarget_3(rectangle, 0, 0);
   }
   virtual void mouseMove_2(Integer x, Integer y)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   void setHelpSet(HelpSet helpSet)
   {
        this.helpSet = helpSet;
   }
};


void AbstractInputRobot_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


