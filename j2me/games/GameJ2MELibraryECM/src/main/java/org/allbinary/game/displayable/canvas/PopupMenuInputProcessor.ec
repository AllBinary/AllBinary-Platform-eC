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
import "BasicMenuInputProcessor"
import "RectangleCollisionUtil"
import "TimeDelayHelper"
import "Rectangle"
import "BasicArrayList"
import "MyCanvas"
import "Canvas"
import "AllBinaryGameCanvas"
import "GameKeyEvent"
import "GameInputStrings"
import "MotionGestureEvent"
import "TouchMotionGestureFactory"
import "MotionGestureInput"
import "GPoint"

public class PopupMenuInputProcessor : BasicMenuInputProcessor
{
public:
   RectangleCollisionUtil rectangleCollisionUtil;
   int CLICK_DELAY;
   TimeDelayHelper clickTimeHelper;
   Rectangle rectangle;

   void jfields_PopupMenuInputProcessor()
   {
    this.rectangleCollisionUtil = RectangleCollisionUtil_getInstance();
    this.CLICK_DELAY = 120;
    this.clickTimeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(this.CLICK_DELAY);
   }
   PopupMenuInputProcessor jinit_PopupMenuInputProcessor_4(BasicArrayList gameKeyEventList, int playerInputId, MyCanvas gameCanvas, Rectangle rectangle)
   {
      {
        jinit_BasicMenuInputProcessor_3(gameKeyEventList, playerInputId, gameCanvas);
        jfields_PopupMenuInputProcessor();
        this.rectangle = rectangle;
      }
      return this;
   }
   virtual void init(Rectangle rectangle)
   {
        this.rectangle = rectangle;
   }
   virtual int processInput(int key)
   {
        if (key == (Canvas_jclinit(), Canvas_KEY_STAR)) {
            AllBinaryGameCanvas gameCanvas;
            gameCanvas = ((AllBinaryGameCanvas)(this.getCanvas()));
            gameCanvas.toggleMenu();
            return 1;
        }
        return 0;
   }
   virtual int processInputList()
   {
      GameInputStrings jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            int motionInputsIndex;
            BasicArrayList list;
            int size;
            int key;
            GameKeyEvent gameKeyEvent;
            motionInputsIndex = this.processMotionInputs();
            list = this.getGameKeyEventList();
            size = list.size();
            key = 0;
            gameKeyEvent = null;
            { int index; for (index = 0; index < size; index++) {
                gameKeyEvent = ((GameKeyEvent)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
                if (gameKeyEvent != null) {
                    key = gameKeyEvent.getKey();
                    if (this.processInput(key) == 1) {
                        break;
                    }
                }
            } }
            this.clear();
            if (size > 0 || motionInputsIndex >= 0) {
                { int jreturnValue = 1; JR_pop(&jtry1); return jreturnValue; }
            } else {
                { int jreturnValue = -1; JR_pop(&jtry1); return jreturnValue; }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp1 = GameInputStrings_getInstance();
            this.logUtil.put(this.commonStrings.EXCEPTION, this, jtemp1.PROCESS_INPUT, e);
            return -1;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual int processMotionInputs()
   {
        int lastIndex;
        lastIndex = this.motionGestureEventList.size() - 1;
        if (lastIndex >= 0) {
            MotionGestureEvent motionGestureEvent;
            motionGestureEvent = ((MotionGestureEvent)(this.motionGestureEventList.objectArray[JR_index((void *)(this.motionGestureEventList.objectArray), lastIndex)]));
            this.processMotionInput(motionGestureEvent);
        }
        this.motionGestureEventList.clear();
        return lastIndex;
   }
   virtual void processMotionInput(MotionGestureEvent motionGestureEvent)
   {
        TouchMotionGestureFactory touchMotionGestureFactory;
        MotionGestureInput motionGestureInput;
        if (motionGestureEvent == null) {
            this.logUtil.putF(JR_lit("Exception: Bug"), this, this.gameInputStrings.PROCESS_MOTION_INPUT);
            return;
        }
        touchMotionGestureFactory = TouchMotionGestureFactory_getInstance();
        motionGestureInput = motionGestureEvent.getMotionGesture();
        if (motionGestureInput == touchMotionGestureFactory.RELEASED) {
            GPoint point;
            GPoint rectPoint;
            point = motionGestureEvent.getCurrentPoint();
            rectPoint = this.rectangle.getPoint();
            if (this.rectangleCollisionUtil.isInside(rectPoint.getX(), rectPoint.getY(), this.rectangle.getMaxX() + 20, this.rectangle.getMaxY(), point.getX(), point.getY())) {
                if (this.clickTimeHelper.isTimeTNT()) {
                    AllBinaryGameCanvas gameCanvas;
                    gameCanvas = ((AllBinaryGameCanvas)(this.getCanvas()));
                    gameCanvas.toggleMenu();
                }
            }
        }
   }
};


void PopupMenuInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


