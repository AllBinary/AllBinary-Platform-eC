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
// package org.allbinary.game.ag.layer.hud.basic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameNotificationHud"
import "UpdateMyFontInterface"
import "GameTickTimeDelayHelperFactory"
import "GameTickTimeDelayHelper"
import "StringUtil"
import "DisplayInfoSingleton"
import "TimeDelayHelper"
import "CircularIndexUtil"
import "GameNotification"
import "SetAndRemoveProcessor"
import "Processor"
import "NextUnremoveableProcessor"
import "CustomGPoint"
import "GameNotificationEventHandler"
import "BasicColor"
import "Font"
import "LogUtil"
import "CommonStrings"
import "Graphics"
import "GPoint"
import "StringMaker"
import "GameAdStateFactory"
import "GameAdState"

public class PlayerGameNotificationHud : GameNotificationHud
{
public:
   GameTickTimeDelayHelper gameTickTimeDelayHelper;
   JString EMPTY_STRING;
   DisplayInfoSingleton displayInfo;
   TimeDelayHelper timeDelayHelper;
   CircularIndexUtil circularIndexUtil;
   GameNotification gameNotification;
   GameNotification permanentGameNotification;
   Processor setAndRemoveProcessor;
   Processor nextUnremoveableProcessor;
   Processor processor;
   JString PERMANENT_GAME_NOTIFICATION;
   JString lastString;
   JString string;
   CustomGPoint point;
   int width;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || GameNotificationHud::jimplements(jname);
   }

   void jfields_PlayerGameNotificationHud()
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_getInstance();
    jtemp1 = StringUtil_getInstance();
    this.EMPTY_STRING = jtemp1.EMPTY_STRING;
    this.displayInfo = DisplayInfoSingleton_getInstance();
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(0);
    this.gameNotification = (GameNotification { }).jinit_GameNotification_0();
    this.permanentGameNotification = (GameNotification { }).jinit_GameNotification_0();
    this.setAndRemoveProcessor = (SetAndRemoveProcessor { }).jinit_SetAndRemoveProcessor_1(this);
    this.nextUnremoveableProcessor = (NextUnremoveableProcessor { }).jinit_NextUnremoveableProcessor_1(this);
    this.processor = Processor_getInstance();
    this.PERMANENT_GAME_NOTIFICATION = JR_lit("Permanent Game Notification: ");
    jtemp2 = StringUtil_getInstance();
    this.lastString = jtemp2.EMPTY_STRING;
    this.string = this.EMPTY_STRING;
    this.point = (CustomGPoint_jclinit(), CustomGPoint_NULL_CUSTOM_POINT);
   }
   PlayerGameNotificationHud jinit_PlayerGameNotificationHud_4(int location, int direction, int bufferZone, BasicColor basicColor)
   {
      {
        GameNotificationEventHandler gameNotificationEventHandler;
        jinit_GameNotificationHud_4(location, direction, bufferZone, basicColor);
        jfields_PlayerGameNotificationHud();
        this.circularIndexUtil = CircularIndexUtil_createInstance(0);
        gameNotificationEventHandler = GameNotificationEventHandler_getInstance();
        gameNotificationEventHandler.removeAllListeners();
        gameNotificationEventHandler.addListenerInterface(this);
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Font font;
            GameNotificationHud::updateMeasurement(graphics);
            font = graphics.getFont_0();
            this.width = font.stringWidth_1_String(this.string);
            this.processor.process();
            this.processor = Processor_getInstance();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            LogUtil logUtil;
            CommonStrings commonStrings;
            logUtil = LogUtil_getInstance();
            commonStrings = CommonStrings_getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual GPoint getPoint(int x, int y)
   {
        this.point = CustomGPoint_getInstance3(0, 0);
        this.point.setX(x);
        this.point.setY(y);
        return this.point;
   }
   virtual void add(JString string, Integer seconds, BasicColor basicColor, Boolean permanent)
   {
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
        if (permanent.booleanValue()) {
            if (this.lastString != string) {
                this.lastString = string;
                jtemp5 = (StringMaker { }).jinit_StringMaker_0();
                jtemp4 = jtemp5.append(this.PERMANENT_GAME_NOTIFICATION);
                jtemp3 = jtemp4.append(string);
                this.logUtil.putF(jtemp3.toString(), this, this.commonStrings.ADD);
            }
            this.permanentGameNotification.add(string, seconds, basicColor);
            this.circularIndexUtil.setSize(this.permanentGameNotification.getSize());
        } else {
            this.gameNotification.add(string, seconds, basicColor);
        }
   }
   virtual void processTick()
   {
      GameAdStateFactory jtemp6;
        if (this.timeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            GameAdState gameAdState;
            jtemp6 = GameAdStateFactory_getInstance();
            gameAdState = jtemp6.getCurrentInstance();
            if (gameAdState.isShowingAtLocation(this.getLocation())) {
                this.offsetY = -54;
            } else {
                this.offsetY = 0;
            }
            if (this.gameNotification.getSize() > 0) {
                this.setAndRemove();
            } else if (this.permanentGameNotification.getSize() > 0) {
                this.setNextUnremoveable();
            } else {
                this.string = this.EMPTY_STRING;
            }
        }
   }
   void setAndRemove()
   {
        this.string = ((JString)(this.gameNotification.stringList.removeAt(0)));
        this.processor = this.setAndRemoveProcessor;
   }
   virtual void setAndRemoveProcess()
   {
        Integer time;
        int iTime;
        this.setX((this.displayInfo.getLastWidth() - this.width) >> 1);
        this.point.setX(this.getX());
        this.point.setY(this.getY());
        time = ((Integer)(this.gameNotification.timeList.removeAt(0)));
        iTime = time.intValue() * 1000;
        if (iTime == 0) {
            iTime = 500;
        }
        this.timeDelayHelper.delay = iTime;
        this.setBasicColorP(((BasicColor)(this.gameNotification.colorList.removeAt(0))));
   }
   void setNextUnremoveable()
   {
        int index;
        index = this.circularIndexUtil.getIndex();
        this.string = ((JString)(this.permanentGameNotification.stringList.objectArray[JR_index((void *)(this.permanentGameNotification.stringList.objectArray), index)]));
        this.processor = this.nextUnremoveableProcessor;
   }
   virtual void setNextUnremoveableProcess()
   {
        int index;
        Integer time;
        index = this.circularIndexUtil.getIndex();
        this.setX((this.displayInfo.getLastWidth() - this.width) >> 1);
        this.point.setX(this.getX());
        this.point.setY(this.getY());
        time = ((Integer)(this.permanentGameNotification.timeList.objectArray[JR_index((void *)(this.permanentGameNotification.timeList.objectArray), index)]));
        this.timeDelayHelper.delay = time.intValue() * 1000;
        this.setBasicColorP(((BasicColor)(this.permanentGameNotification.colorList.objectArray[JR_index((void *)(this.permanentGameNotification.colorList.objectArray), index)])));
        this.circularIndexUtil.next();
   }
   virtual void clear()
   {
        this.gameNotification.clear();
        this.permanentGameNotification.clear();
   }
   virtual void paint(Graphics graphics)
   {
        this.myFontProcessor.process(graphics);
        GameNotificationHud::paintString(graphics, this.string);
   }
};


void PlayerGameNotificationHud_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


