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
import "GameKeyEventFactory"
import "TimeDelayHelper"
import "InputFeatureFactory"
import "ScrollSelectionForm"
import "BasicArrayList"
import "MyCanvas"
import "Canvas"
import "PrimaryPlayerQueueFactory"
import "SelectSound"
import "CommandCurrentSelectionForm"
import "Command"
import "Features"
import "OpenGLFeatureFactory"
import "SWTUtil"
import "GameCommandsFactory"
import "PrimaryThreadPool"
import "CommandRunnable"
import "GameKeyEvent"
import "MotionGestureEvent"
import "TouchMotionGestureFactory"
import "MotionGestureInput"
import "GPoint"
import "StringMaker"

//In general allow scrolling of the menu and selection the center item
public class CommandFormInputProcessor : BasicMenuInputProcessor
{
public:
   int MOTION_GESTURE_SOURCE_ID;
   int CLICK_DELAY;
   TimeDelayHelper clickTimeHelper;
   int DOUBLE_CLICK_DELAY;
   TimeDelayHelper doubleClickTimeHelper;
   bool isSingleKeyProcessing;
   ScrollSelectionForm form;
   bool hasPressed;
   JString PROCESS_COMMAND;
   JString NAME_LABEL;

   void jfields_CommandFormInputProcessor()
   {
      GameKeyEventFactory jtemp1;
      InputFeatureFactory jtemp2;
    jtemp1 = GameKeyEventFactory_getInstance();
    this.MOTION_GESTURE_SOURCE_ID = jtemp1.MOTION_GESTURE_SOURCE_ID;
    this.CLICK_DELAY = 150;
    this.clickTimeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(this.CLICK_DELAY);
    this.DOUBLE_CLICK_DELAY = 1200;
    this.doubleClickTimeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(this.DOUBLE_CLICK_DELAY);
    jtemp2 = InputFeatureFactory_getInstance();
    this.isSingleKeyProcessing = jtemp2.isSingleKeyProcessing();
    this.hasPressed = false;
    this.PROCESS_COMMAND = JR_lit("processCommand");
    this.NAME_LABEL = JR_lit(" ScrollSelectionForm: ");
   }
   CommandFormInputProcessor jinit_CommandFormInputProcessor_4(BasicArrayList gameKeyEventList, int playerInputId, MyCanvas gameCanvas, ScrollSelectionForm form)
   {
      {
        jinit_BasicMenuInputProcessor_3(gameKeyEventList, playerInputId, gameCanvas);
        jfields_CommandFormInputProcessor();
        this.form = form;
      }
      return this;
   }
   virtual int processInput(int key)
   {
      PlayerQueue jtemp3;
      PlayerQueue jtemp4;
        if (key == (Canvas_jclinit(), Canvas_LEFT) || key == (Canvas_jclinit(), Canvas_RIGHT) || key == (Canvas_jclinit(), Canvas_UP) || key == (Canvas_jclinit(), Canvas_DOWN)) {
            jtemp4 = PrimaryPlayerQueueFactory_getInstance();
            jtemp4.add(SelectSound_getInstance());
            this.form.processInputKey(key);
            return 1;
        } else if (key == (Canvas_jclinit(), Canvas_FIRE)) {
            jtemp3 = PrimaryPlayerQueueFactory_getInstance();
            jtemp3.add(SelectSound_getInstance());
            return this.processCommand();
        }
        return 0;
   }
   int processCommand()
   {
      GameCommandsFactory jtemp5;
      ThreadPool jtemp6;
      CommandRunnable jtemp7;
      GameCommandsFactory jtemp8;
        CommandCurrentSelectionForm commandCurrentSelectionForm;
        Command command;
        Features features;
        OpenGLFeatureFactory openGLFeatureFactory;
        commandCurrentSelectionForm = ((CommandCurrentSelectionForm)(this.form));
        command = commandCurrentSelectionForm.getSelectedCommand();
        this.logUtil.putF(command.toString(), this, this.PROCESS_COMMAND);
        features = Features_getInstance();
        openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
        jtemp5 = GameCommandsFactory_getInstance();
        if ((SWTUtil_jclinit(), SWTUtil_isSWT) && features.isFeature(openGLFeatureFactory.OPENGL) && command != jtemp5.EXIT_COMMAND) {
            jtemp7 = (CommandRunnable { }).jinit_CommandRunnable_2(this, command);
            jtemp7.run();
        } else {
            jtemp6 = PrimaryThreadPool_getInstance();
            jtemp6.runTask((CommandRunnable { }).jinit_CommandRunnable_2(this, command));
        }
        jtemp8 = GameCommandsFactory_getInstance();
        if (command == jtemp8.QUIT_COMMAND) {
            return -1;
        } else {
            return 1;
        }
   }
   virtual int processInputList()
   {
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
                key = gameKeyEvent.getKey();
                if (gameKeyEvent.getSourceId() != this.MOTION_GESTURE_SOURCE_ID) {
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
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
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
      PlayerQueue jtemp9;
        TouchMotionGestureFactory touchMotionGestureFactory;
        MotionGestureInput motionGestureInput;
        touchMotionGestureFactory = TouchMotionGestureFactory_getInstance();
        motionGestureInput = motionGestureEvent.getMotionGesture();
        if (motionGestureInput == touchMotionGestureFactory.RELEASED) {
            GPoint point;
            point = motionGestureEvent.getCurrentPoint();
            if (this.form.isInForm(point)) {
                int index;
                index = this.form.getSelectedIndexForPoint(point);
                if (index != -1) {
                    jtemp9 = PrimaryPlayerQueueFactory_getInstance();
                    jtemp9.add(SelectSound_getInstance());
                    if (index == this.form.getSelectedIndex()) {
                        if (this.clickTimeHelper.isTimeTNT()) {
                            this.processCommand();
                        }
                    } else {
                        this.form.setSelectedIndex(index);
                    }
                } else {
                }
            }
            if (this.hasPressed) {
                if (!this.doubleClickTimeHelper.isTimeTNT()) {
                    this.logUtil.putF(JR_lit("Double Press"), this, this.gameInputStrings.PROCESS_MOTION_INPUT);
                    this.processCommand();
                }
                this.doubleClickTimeHelper.delay = this.DOUBLE_CLICK_DELAY;
                this.doubleClickTimeHelper.setStartTimeTNT();
            }
            this.hasPressed = 0;
        } else if (motionGestureInput == touchMotionGestureFactory.PRESSED) {
            this.doubleClickTimeHelper.delay = 0;
            this.hasPressed = 1;
        }
   }
   virtual JString toString()
   {
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
        jtemp13 = (StringMaker { }).jinit_StringMaker_0();
        jtemp12 = jtemp13.append(BasicMenuInputProcessor::toString());
        jtemp11 = jtemp12.append(this.NAME_LABEL);
        jtemp10 = jtemp11.append(this.form.toString());
        return jtemp10.toString();
   }
};


void CommandFormInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


