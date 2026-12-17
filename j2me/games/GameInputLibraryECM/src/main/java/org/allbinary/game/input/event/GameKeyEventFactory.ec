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
// package org.allbinary.game.input.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "LogUtil"
import "GameKeyEvent"
import "InputFactory"
import "GameKeyEventSourceInterface"
import "Input"

public class GameKeyEventFactory : JObject
{
public:
   LogUtil logUtil;
   int TOUCH_BUTTON_SOURCE_ID;
   int MOTION_GESTURE_SOURCE_ID;
   int MAX_SOURCES;
   GameKeyEvent * * ARRAY;

   void jfields_GameKeyEventFactory()
   {
      InputFactory jtemp3;
    this.logUtil = LogUtil_getInstance();
    this.TOUCH_BUTTON_SOURCE_ID = 2;
    this.MOTION_GESTURE_SOURCE_ID = 3;
    this.MAX_SOURCES = 4;
    jtemp3 = InputFactory_getInstance();
    this.ARRAY = ((GameKeyEvent * *) JR_newArray2(sizeof(GameKeyEvent), 2, this.MAX_SOURCES, jtemp3.MAX));
   }
   GameKeyEventFactory jinit_GameKeyEventFactory_0()
   {
      jinit_JObject_0();
      jfields_GameKeyEventFactory();
      {
      }
      return this;
   }
   virtual void init()
   {
      InputFactory jtemp4;
        NullUtil nullUtil;
        int size;
        nullUtil = NullUtil_getInstance();
        jtemp4 = InputFactory_getInstance();
        size = jtemp4.MAX;
        
        { int index; for (index = this.MAX_SOURCES; --index >= 0; ) {
            
            { int index2; for (index2 = size; --index2 >= 0; ) {
                this.ARRAY[JR_index((void *)(this.ARRAY), index)][index2] = GameKeyEvent_createEvent(nullUtil.NULL_OBJECT, index, index2);
            } }
        } }
   }
   virtual GameKeyEvent getInstanceForKey(JObject anyType, int key)
   {
        GameKeyEvent gameKeyEvent;
        gameKeyEvent = this.ARRAY[JR_index((void *)(this.ARRAY), ((int (*)(void *))JR_method(anyType, "getSourceId"))(anyType))][key];
        return gameKeyEvent;
   }
   virtual GameKeyEvent getInstanceForInput(JObject anyType, Input input)
   {
        GameKeyEvent gameKeyEvent;
        gameKeyEvent = this.ARRAY[JR_index((void *)(this.ARRAY), ((int (*)(void *))JR_method(anyType, "getSourceId"))(anyType))][input.getId()];
        return gameKeyEvent;
   }
};

JObject GameKeyEventFactory_instance;

void GameKeyEventFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   GameKeyEventFactory_instance = jtemp1.NULL_OBJECT;
}

GameKeyEventFactory GameKeyEventFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((GameKeyEventFactory_jclinit(), GameKeyEventFactory_instance) == jtemp2.NULL_OBJECT) {
            GameKeyEventFactory_instance = (GameKeyEventFactory { }).jinit_GameKeyEventFactory_0();
        }
        return ((GameKeyEventFactory)((GameKeyEventFactory_jclinit(), GameKeyEventFactory_instance)));
}


