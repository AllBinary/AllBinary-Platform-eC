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
// package org.allbinary.input.automation.robot
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbstractInputRobot"
import "InputRobotInterface"
import "LogUtil"
import "HelpSet"
import "PointFactory"
import "Point"
import "BufferedImage"
import "Rectangle"
import "Color"

public class NullInputRobot : AbstractInputRobot
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "InputRobotInterface") || AbstractInputRobot::jimplements(jname);
   }

   void jfields_NullInputRobot()
   {
    this.logUtil = LogUtil_getInstance();
   }
   NullInputRobot jinit_NullInputRobot_0()
   {
      {
        jinit_AbstractInputRobot_1(null);
        jfields_NullInputRobot();
      }
      return this;
   }
   virtual JString getName()
   {
        return (NullInputRobot_jclinit(), NullInputRobot_NAME);
   }
   virtual HelpSet getHelpSet()
   {
        return null;
   }
   virtual Point getMousePoint()
   {
        return PointFactory_getInstance2(0, 0);
   }
   virtual void keyPress(Integer keycode)
   {
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("KeyCode: ")), JR_ofObject(keycode)), this, JR_lit("keyPress"));
   }
   virtual void keyRelease(Integer keycode)
   {
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("KeyCode: ")), JR_ofObject(keycode)), this, JR_lit("keyRelease"));
   }
   virtual void mouseMove_2(Integer x, Integer y)
   {
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("X: ")), JR_ofObject(x))), JR_ofString(JR_lit(" Y: ")))), JR_ofObject(y)), this, JR_lit("mouseMove"));
   }
   virtual void mousePress(Integer buttons)
   {
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Buttons: ")), JR_ofObject(buttons)), this, JR_lit("mousePress"));
   }
   virtual void mouseRelease(Integer buttons)
   {
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Buttons: ")), JR_ofObject(buttons)), this, JR_lit("mouseRelease"));
   }
   virtual BufferedImage createScreenCapture(Rectangle screenRect)
   {
        return null;
   }
   virtual void delay(Integer ms)
   {
   }
   virtual Integer getAutoDelay()
   {
        return -1;
   }
   virtual Color getPixelColor(Integer x, Integer y)
   {
        return null;
   }
   virtual bool isAutoWaitForIdle()
   {
        return false;
   }
   virtual void mouseWheel(Integer wheelAmt)
   {
   }
   virtual void setAutoDelay(Integer ms)
   {
   }
   virtual void setAutoWaitForIdle(bool isOn)
   {
   }
   virtual JString toString()
   {
        return JR_lit("DirectXWindowsInputRobot");
   }
   virtual void waitForIdle()
   {
   }
   virtual void mouseMove_1(Point point)
   {
        AbstractInputRobot::mouseMove_1(point);
   }
   virtual void mouseMoveToTarget_1(Rectangle rectangle)
   {
        AbstractInputRobot::mouseMoveToTarget_1(rectangle);
   }
   virtual void mouseMoveToTarget_3(Rectangle rectangle, Integer x, Integer y)
   {
        AbstractInputRobot::mouseMoveToTarget_3(rectangle, x, y);
   }
};

JString NullInputRobot_LIBRARY_NAME;
JString NullInputRobot_NAME;

void NullInputRobot_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullInputRobot_LIBRARY_NAME = JR_lit("null");
   
   NullInputRobot_NAME = JR_lit("NULL");
}


