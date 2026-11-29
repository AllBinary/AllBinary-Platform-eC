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
import "InputRobotInterface"
import "LogUtil"
import "Robot"
import "GraphicsDevice"
import "HelpSet"
import "MouseInfo"
import "Point"
import "PointHelper"
import "StringMaker"
import "StringUtil"
import "Rectangle"
import "BufferedImage"
import "Color"

public class InputRobot : JObject
{
public:
   LogUtil logUtil;
   Robot robot;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "InputRobotInterface") || JObject::jimplements(jname);
   }

   void jfields_InputRobot()
   {
    this.logUtil = LogUtil_getInstance();
   }
   InputRobot jinit_InputRobot_1(GraphicsDevice graphicsDevice)
   {
      jinit_JObject_0();
      jfields_InputRobot();
      {
        this.robot = (Robot { }).jinit_Robot_1(graphicsDevice);
      }
      return this;
   }
   virtual JString getName()
   {
        return (InputRobot_jclinit(), InputRobot_NAME);
   }
   virtual HelpSet getHelpSet()
   {
        return null;
   }
   virtual Point getMousePoint()
   {
        Point point;
        
        point = MouseInfo_getPointerInfo().getLocation();
        return point;
   }
   virtual void mouseMoveToTarget_3(Rectangle rectangle, Integer x, Integer y)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringUtil jtemp9;
        Point point;
        JString message;
        point = PointHelper_getCenterPoint(rectangle);
        this.robot.mouseMove(point.x + x, point.y + y);
        jtemp8 = (StringMaker { }).jinit_StringMaker_0();
        jtemp7 = jtemp8.append(JR_lit("Moved Mouse To: x: "));
        jtemp6 = jtemp7.appendint(point.x);
        jtemp5 = jtemp6.append(JR_lit(" y: "));
        jtemp9 = StringUtil_getInstance();
        jtemp4 = jtemp5.appendint(point.y);
        jtemp3 = jtemp4.append(JR_lit(" in the middle of: "));
        jtemp2 = jtemp3.append(jtemp9.toString1(rectangle));
        message = jtemp2.toString();
        this.logUtil.putF(message, this, JR_lit("moveMouseToTarget"));
   }
   virtual void mouseMove_1(Point point)
   {
        this.mouseMove_2_intint(point.x, point.y);
   }
   virtual void mouseMove_2_intint(int x, int y)
   {
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
        JString message;
        this.robot.mouseMove(x, y);
        jtemp14 = (StringMaker { }).jinit_StringMaker_0();
        jtemp13 = jtemp14.append(JR_lit("Moved Mouse To: x: "));
        jtemp12 = jtemp13.appendint(x);
        jtemp11 = jtemp12.append(JR_lit(" y: "));
        jtemp10 = jtemp11.appendint(y);
        message = jtemp10.toString();
        this.logUtil.putF(message, this, JR_lit("moveMouse"));
   }
   virtual void mouseMoveToTarget_1(Rectangle rectangle)
   {
        this.mouseMoveToTarget_3(rectangle, 0, 0);
   }
   virtual BufferedImage createScreenCapture(Rectangle screenRect)
   {
        return this.robot.createScreenCapture(screenRect);
   }
   virtual void delay(Integer ms)
   {
        this.robot.delay(ms);
   }
   virtual Integer getAutoDelay()
   {
        return this.robot.getAutoDelay();
   }
   virtual Color getPixelColor(Integer x, Integer y)
   {
        return this.robot.getPixelColor(x, y);
   }
   virtual bool isAutoWaitForIdle()
   {
        return this.robot.isAutoWaitForIdle();
   }
   virtual void keyPress(Integer keycode)
   {
        this.robot.keyPress(keycode);
   }
   virtual void keyRelease(Integer keycode)
   {
        this.robot.keyRelease(keycode);
   }
   virtual void mouseMove_2(Integer x, Integer y)
   {
        this.robot.mouseMove(x, y);
   }
   virtual void mousePress(Integer buttons)
   {
        this.robot.mousePress(buttons);
   }
   virtual void mouseRelease(Integer buttons)
   {
        this.robot.mouseRelease(buttons);
   }
   virtual void mouseWheel(Integer wheelAmt)
   {
        this.robot.mouseWheel(wheelAmt);
   }
   virtual void setAutoDelay(Integer ms)
   {
        this.robot.setAutoDelay(ms);
   }
   virtual void setAutoWaitForIdle(bool isOn)
   {
        this.robot.setAutoWaitForIdle(isOn);
   }
   virtual JString toString()
   {
        return this.robot.toString();
   }
   virtual void waitForIdle()
   {
        this.robot.waitForIdle();
   }
   virtual void on()
   {
   }
   virtual void off()
   {
   }
};

JString InputRobot_NAME;

void InputRobot_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InputRobot_NAME = JR_lit("Java Robot");
}


