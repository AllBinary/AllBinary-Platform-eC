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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryGameLayer"
import "GameInputInterface"
import "GameInputProcessor"
import "InputFactory"
import "StringUtil"
import "RectangleFactory"
import "ViewPosition"
import "GameInputProcessorUtil"
import "NullPaintable"
import "PaintableInterface"
import "TestInputInterface"
import "Canvas"
import "AllBinaryLayerManager"
import "GameKeyEvent"
import "BasicArrayList"
import "Graphics"

public class TestingInputSingleton : AllBinaryGameLayer
{
public:
   GameInputProcessor * inputProcessorArray;
   JObject testInputPaintable;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameInputInterface") || !strcmp(jname, "NamedInterface") || AllBinaryGameLayer::jimplements(jname);
   }

   void jfields_TestingInputSingleton()
   {
      InputFactory jtemp1;
    jtemp1 = InputFactory_getInstance();
    this.inputProcessorArray = ((GameInputProcessor *) JR_newArray(sizeof(GameInputProcessor), jtemp1.MAX));
    this.testInputPaintable = NullPaintable_getInstance();
   }
   TestingInputSingleton jinit_TestingInputSingleton_0()
   {
      StringUtil jtemp2;
      {
        jtemp2 = StringUtil_getInstance();
        jinit_AllBinaryGameLayer_3(jtemp2.EMPTY_STRING, (RectangleFactory_jclinit(), RectangleFactory_SINGLETON), ViewPosition_getInstanceD());
        jfields_TestingInputSingleton();
        GameInputProcessorUtil_init((void *)(this.inputProcessorArray));
      }
      return this;
   }
   virtual void initInputProcessors()
   {
   }
   virtual void initInputProcessorsForTestInput(JObject aTestInputInterface)
   {
        JObject testInputInterface;
        testInputInterface = aTestInputInterface;
        this.testInputPaintable = testInputInterface;
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_UP))] = null /* Java anonymous class of GameInputProcessor: not converted */;
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_DOWN))] = null /* Java anonymous class of GameInputProcessor: not converted */;
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_LEFT))] = null /* Java anonymous class of GameInputProcessor: not converted */;
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_RIGHT))] = null /* Java anonymous class of GameInputProcessor: not converted */;
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM7))] = null /* Java anonymous class of GameInputProcessor: not converted */;
        this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM9))] = null /* Java anonymous class of GameInputProcessor: not converted */;
        GameInputProcessorUtil_init((void *)(this.inputProcessorArray));
   }
   virtual void processInputList(AllBinaryLayerManager allbinaryLayerManager, BasicArrayList list)
   {
      GameInputProcessor jtemp3;
        int key;
        GameKeyEvent gameKeyEvent;
        int size;
        key = 0;
        gameKeyEvent = null;
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            gameKeyEvent = (((GameKeyEvent)(list.objectArray[JR_index((void *)(list.objectArray), index)])));
            key = gameKeyEvent.getKey();
            jtemp3 = this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), key)];
            jtemp3.processEvent(allbinaryLayerManager, (GameKeyEvent_jclinit(), GameKeyEvent_NONE));
        } }
   }
   virtual void processInput(AllBinaryLayerManager allbinaryLayerManager)
   {
      BasicArrayList jtemp4;
        this.processInputList(allbinaryLayerManager, this.getGameKeyEventList());
        jtemp4 = this.getGameKeyEventList();
        jtemp4.clear();
   }
   virtual void paint(Graphics graphics)
   {
        ((void (*)(void *, void *))JR_method(this.testInputPaintable, "paint"))(this.testInputPaintable, graphics);
   }
   virtual bool implmentsGameInputInterface()
   {
        return true;
   }
};

TestingInputSingleton TestingInputSingleton_instance;

void TestingInputSingleton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TestingInputSingleton_instance = (TestingInputSingleton { }).jinit_TestingInputSingleton_0();
}

TestingInputSingleton TestingInputSingleton_getInstance()
{
        return (TestingInputSingleton_jclinit(), TestingInputSingleton_instance);
}


