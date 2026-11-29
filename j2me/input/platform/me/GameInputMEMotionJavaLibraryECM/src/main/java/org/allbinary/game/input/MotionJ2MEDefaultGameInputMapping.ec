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
import "PersistentInputMapping"
import "GamePersistanceStrings"
import "InputToGameKeyMapping"
import "GameKeyFactory"
import "TouchMotionGestureFactory"
import "BasicTouchInputFactory"

public class MotionJ2MEDefaultGameInputMapping : PersistentInputMapping
{
public:
   MotionJ2MEDefaultGameInputMapping jinit_MotionJ2MEDefaultGameInputMapping_0()
   {
      GamePersistanceStrings jtemp1;
      TouchMotionGestureFactory jtemp2;
      TouchMotionGestureFactory jtemp3;
      TouchMotionGestureFactory jtemp4;
      TouchMotionGestureFactory jtemp5;
      {
        InputToGameKeyMapping inputToGameKeyMapping;
        GameKeyFactory gameKeyFactory;
        BasicTouchInputFactory basicTouchInputFactory;
        jtemp1 = GamePersistanceStrings_getInstance();
        jinit_PersistentInputMapping_1(jtemp1.DEFAULT_INPUT_MAPPING_RECORD_ID);
        inputToGameKeyMapping = this.getInputMapping();
        gameKeyFactory = GameKeyFactory_getInstance();
        inputToGameKeyMapping.add(gameKeyFactory.UP, gameKeyFactory.KEY_NUM2);
        inputToGameKeyMapping.add(gameKeyFactory.LEFT, gameKeyFactory.KEY_NUM4);
        inputToGameKeyMapping.add(gameKeyFactory.RIGHT, gameKeyFactory.KEY_NUM6);
        inputToGameKeyMapping.add(gameKeyFactory.DOWN, gameKeyFactory.KEY_NUM8);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM1, gameKeyFactory.GAME_A);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM3, gameKeyFactory.GAME_B);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM7, gameKeyFactory.GAME_C);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM9, gameKeyFactory.GAME_D);
        inputToGameKeyMapping.add(gameKeyFactory.LEVEL_DOWN, gameKeyFactory.LEVEL_DOWN);
        inputToGameKeyMapping.add(gameKeyFactory.LEVEL_UP, gameKeyFactory.LEVEL_UP);
        inputToGameKeyMapping.add(gameKeyFactory.UP, gameKeyFactory.UP);
        inputToGameKeyMapping.add(gameKeyFactory.DOWN, gameKeyFactory.DOWN);
        inputToGameKeyMapping.add(gameKeyFactory.LEFT, gameKeyFactory.LEFT);
        inputToGameKeyMapping.add(gameKeyFactory.RIGHT, gameKeyFactory.RIGHT);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_POUND, gameKeyFactory.KEY_POUND);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_STAR, gameKeyFactory.KEY_STAR);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM1, gameKeyFactory.KEY_NUM1);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM3, gameKeyFactory.KEY_NUM3);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM5, gameKeyFactory.KEY_NUM5);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM7, gameKeyFactory.KEY_NUM7);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM9, gameKeyFactory.KEY_NUM9);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM0, gameKeyFactory.KEY_NUM0);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM1, gameKeyFactory.FIRE);
        jtemp2 = TouchMotionGestureFactory_getInstance();
        inputToGameKeyMapping.add(gameKeyFactory.UP, jtemp2.UP);
        jtemp3 = TouchMotionGestureFactory_getInstance();
        inputToGameKeyMapping.add(gameKeyFactory.DOWN, jtemp3.DOWN);
        jtemp4 = TouchMotionGestureFactory_getInstance();
        inputToGameKeyMapping.add(gameKeyFactory.LEFT, jtemp4.LEFT);
        jtemp5 = TouchMotionGestureFactory_getInstance();
        inputToGameKeyMapping.add(gameKeyFactory.RIGHT, jtemp5.RIGHT);
        basicTouchInputFactory = BasicTouchInputFactory_getInstance();
        inputToGameKeyMapping.add(gameKeyFactory.UP, basicTouchInputFactory.UP);
        inputToGameKeyMapping.add(gameKeyFactory.LEFT, basicTouchInputFactory.LEFT);
        inputToGameKeyMapping.add(gameKeyFactory.RIGHT, basicTouchInputFactory.RIGHT);
        inputToGameKeyMapping.add(gameKeyFactory.DOWN, basicTouchInputFactory.DOWN);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM0, basicTouchInputFactory.SPECIAL_BUTTON_FIVE);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM7, basicTouchInputFactory.SPECIAL_BUTTON_FOUR);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM9, basicTouchInputFactory.SPECIAL_BUTTON_THREE);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM1, basicTouchInputFactory.SPECIAL_BUTTON_TWO);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM3, basicTouchInputFactory.SPECIAL_BUTTON_ONE);
        inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM2, basicTouchInputFactory.SPECIAL_BUTTON_SIX);
      }
      return this;
   }
};


void MotionJ2MEDefaultGameInputMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


