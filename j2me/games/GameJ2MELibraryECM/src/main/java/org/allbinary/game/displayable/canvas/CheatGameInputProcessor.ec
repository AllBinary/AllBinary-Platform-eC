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
import "PlayerGameInput"
import "AllBinaryGameCanvas"
import "SpecialGameInputFactory"
import "SpecialGameInputInterface"
import "BasicArrayListD"
import "GameKeyFactory"
import "AllBinaryGameLayerManager"
import "BasicArrayList"
import "GameKeyEventUtil"
import "GameKeyEvent"

public class CheatGameInputProcessor : PlayerGameInput
{
public:
   JString PROCESS_GAME;
   AllBinaryGameCanvas gameCanvas;
   GameKeyFactory gameKeyFactory;

   void jfields_CheatGameInputProcessor()
   {
    this.PROCESS_GAME = JR_lit("processGame");
    this.gameKeyFactory = GameKeyFactory_getInstance();
   }
   CheatGameInputProcessor jinit_CheatGameInputProcessor_1(AllBinaryGameCanvas gameCanvas)
   {
      {
        jinit_PlayerGameInput_3((BasicArrayListD { }).jinit_BasicArrayListD_0(), (BasicArrayListD { }).jinit_BasicArrayListD_0(), -1);
        jfields_CheatGameInputProcessor();
        this.gameCanvas = gameCanvas;
      }
      return this;
   }
   virtual void update()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AllBinaryGameLayerManager gameLayerManager;
            BasicArrayList list;
            int size;
            gameLayerManager = this.gameCanvas.getLayerManager();
            list = this.getGameKeyEventList();
            size = list.size();
            { int index; for (index = 0; index < size; index++) {
                JObject anyType;
                int key;
                anyType = list.objectArray[JR_index((void *)(list.objectArray), index)];
                key = GameKeyEventUtil_getKey(anyType);
                if (key == this.gameKeyFactory.LEVEL_DOWN.getId()) {
                    ((void (*)(void *))JR_method((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor), "strafeLeft"))((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor));
                    break;
                } else if (key == this.gameKeyFactory.LEVEL_UP.getId()) {
                    ((void (*)(void *))JR_method((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor), "strafeRight"))((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor));
                    break;
                }
                if (key == this.gameKeyFactory.LEFT.getId()) {
                    ((void (*)(void *))JR_method((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor), "left"))((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor));
                    break;
                } else if (key == this.gameKeyFactory.RIGHT.getId()) {
                    ((void (*)(void *))JR_method((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor), "right"))((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor));
                    break;
                } else if (key == this.gameKeyFactory.UP.getId()) {
                    ((void (*)(void *))JR_method((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor), "up"))((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor));
                    break;
                } else if (key == this.gameKeyFactory.DOWN.getId()) {
                    ((void (*)(void *))JR_method((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor), "down"))((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor));
                    break;
                } else if (key == this.gameKeyFactory.KEY_NUM1.getId()) {
                    ((void (*)(void *, void *, void *))JR_method((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor), "special1"))((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor), gameLayerManager, (GameKeyEvent_jclinit(), GameKeyEvent_NONE));
                    break;
                } else if (key == this.gameKeyFactory.KEY_NUM3.getId()) {
                    ((void (*)(void *, void *, void *))JR_method((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor), "special2"))((CheatGameInputProcessor_jclinit(), CheatGameInputProcessor_inputProcessor), gameLayerManager, (GameKeyEvent_jclinit(), GameKeyEvent_NONE));
                    break;
                }
            } }
            list.clear();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

JObject CheatGameInputProcessor_inputProcessor;

void CheatGameInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CheatGameInputProcessor_inputProcessor = (SpecialGameInputFactory_jclinit(), SpecialGameInputFactory_NO_SPECIAL_GAME_INPUT);
}


