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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "RectangleCollisionUtil"
import "UpGameKeyEventHandler"
import "DownGameKeyEventHandler"
import "BasicTouchInputFactory"
import "TouchButtonInput"
import "CurrentlyPressedTouchButtonSingleton"
import "ReleaseHelper"
import "TouchScreenFactory"
import "MultitouchReleaseHelper"
import "GameKeyEvent"
import "TouchButtonFactory"
import "BasicArrayList"
import "Rectangle"
import "GPoint"
import "TouchButton"

public class TouchButtonRecognizer : JObject
{
public:
   LogUtil logUtil;
   RectangleCollisionUtil rectangleCollisionUtil;
   UpGameKeyEventHandler upGameKeyEventHandler;
   DownGameKeyEventHandler downGameKeyEventHandler;
   TouchButtonInput lastPressedTouchButtonInput;
   CurrentlyPressedTouchButtonSingleton currentlyPressedTouchButtonSingleton;
   ReleaseHelper releaseHelper;

   void jfields_TouchButtonRecognizer()
   {
      BasicTouchInputFactory jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.rectangleCollisionUtil = RectangleCollisionUtil_getInstance();
    this.upGameKeyEventHandler = UpGameKeyEventHandler_getInstance();
    this.downGameKeyEventHandler = DownGameKeyEventHandler_getInstance();
    jtemp1 = BasicTouchInputFactory_getInstance();
    this.lastPressedTouchButtonInput = jtemp1.NONE;
    this.currentlyPressedTouchButtonSingleton = CurrentlyPressedTouchButtonSingleton_getInstance();
   }
   TouchButtonRecognizer jinit_TouchButtonRecognizer_0()
   {
      TouchScreenFactory jtemp2;
      jinit_JObject_0();
      jfields_TouchButtonRecognizer();
      {
        jtemp2 = TouchScreenFactory_getInstance();
        if (jtemp2.isMultiTouch()) {
            this.releaseHelper = (MultitouchReleaseHelper { }).jinit_MultitouchReleaseHelper_1(this);
        } else {
            this.releaseHelper = (ReleaseHelper { }).jinit_ReleaseHelper_1(this);
        }
      }
      return this;
   }
   void processRelease(TouchButtonInput touchButtonInput, int deviceId)
   {
      UpGameKeyEventHandlerBase jtemp3;
        GameKeyEvent gameKeyEvent;
        this.releaseHelper.release(touchButtonInput, deviceId);
        gameKeyEvent = touchButtonInput.getGameKeyEvent();
        this.upGameKeyEventHandler.fireEvent(gameKeyEvent);
        jtemp3 = this.upGameKeyEventHandler.getInstanceForDevice(deviceId);
        jtemp3.fireEvent(gameKeyEvent);
        this.currentlyPressedTouchButtonSingleton.remove(touchButtonInput);
   }
   virtual bool releaseTouchButtonInput(int x, int y, int deviceId)
   {
      TouchButtonFactory jtemp4;
      BasicTouchInputFactory jtemp5;
        TouchButtonInput touchButtonInput;
        touchButtonInput = this.lastPressedTouchButtonInput;
        if (this.currentlyPressedTouchButtonSingleton.contains(touchButtonInput)) {
            jtemp5 = BasicTouchInputFactory_getInstance();
            this.lastPressedTouchButtonInput = jtemp5.NONE;
            this.processRelease(touchButtonInput, deviceId);
            return true;
        } else {
            BasicArrayList list;
            Rectangle rectangle;
            GPoint point;
            TouchButton touchButton;
            jtemp4 = TouchButtonFactory_getInstance();
            list = jtemp4.getList();
            rectangle = null;
            point = null;
            touchButton = null;
            { int index; for (index = list.size() - 1; index >= 0; index--) {
                touchButton = ((TouchButton)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
                rectangle = touchButton.getRectangle();
                point = rectangle.getPoint();
                if (this.rectangleCollisionUtil.isInside(point.getX(), point.getY(), rectangle.getMaxX(), rectangle.getMaxY(), x, y)) {
                    touchButtonInput = touchButton.getTouchButtonInput();
                    this.processRelease(touchButtonInput, deviceId);
                    return true;
                }
            } }
        }
        return false;
   }
   virtual bool pressTouchButtonInput(int x, int y, int deviceId)
   {
      TouchButtonFactory jtemp6;
      DownGameKeyEventHandlerBase jtemp7;
        BasicArrayList list;
        Rectangle rectangle;
        GPoint point;
        TouchButton touchButton;
        TouchButtonInput touchButtonInput;
        GameKeyEvent gameKeyEvent;
        jtemp6 = TouchButtonFactory_getInstance();
        list = jtemp6.getList();
        rectangle = null;
        point = null;
        touchButton = null;
        touchButtonInput = null;
        gameKeyEvent = null;
        { int index; for (index = list.size() - 1; index >= 0; index--) {
            touchButton = ((TouchButton)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            rectangle = touchButton.getRectangle();
            point = rectangle.getPoint();
            if (this.rectangleCollisionUtil.isInside(point.getX(), point.getY(), rectangle.getMaxX(), rectangle.getMaxY(), x, y)) {
                touchButtonInput = touchButton.getTouchButtonInput();
                if (!this.currentlyPressedTouchButtonSingleton.contains(touchButtonInput)) {
                    this.releaseHelper.release(touchButtonInput, deviceId);
                    this.lastPressedTouchButtonInput = touchButtonInput;
                    this.currentlyPressedTouchButtonSingleton.add(touchButtonInput);
                    gameKeyEvent = touchButtonInput.getGameKeyEvent();
                    this.downGameKeyEventHandler.fireEvent(gameKeyEvent);
                    jtemp7 = this.downGameKeyEventHandler.getInstanceForDevice(deviceId);
                    jtemp7.fireEvent(gameKeyEvent);
                }
                return true;
            }
        } }
        return false;
   }
};


void TouchButtonRecognizer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


