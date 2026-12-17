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
import "GameKeyFactory"
import "GameKey"
import "InputFactory"
import "Input"

public class J2MEKeyFactory : JObject
{
public:
   GameKeyFactory gameKeyFactory;

   void jfields_J2MEKeyFactory()
   {
    this.gameKeyFactory = GameKeyFactory_getInstance();
   }
   J2MEKeyFactory jinit_J2MEKeyFactory_0()
   {
      jinit_JObject_0();
      jfields_J2MEKeyFactory();
      {
      }
      return this;
   }
   virtual void init()
   {
      GameKey jtemp1;
        GameKey * gameKeyArray;
        InputFactory inputFactory;
        gameKeyArray = ((GameKey *) JR_arrayOfRef(24, this.gameKeyFactory.DOWN, this.gameKeyFactory.FIRE, this.gameKeyFactory.GAME_A, this.gameKeyFactory.GAME_B, this.gameKeyFactory.GAME_C, this.gameKeyFactory.GAME_D, this.gameKeyFactory.KEY_NUM0, this.gameKeyFactory.KEY_NUM1, this.gameKeyFactory.KEY_NUM2, this.gameKeyFactory.KEY_NUM3, this.gameKeyFactory.KEY_NUM4, this.gameKeyFactory.KEY_NUM5, this.gameKeyFactory.KEY_NUM6, this.gameKeyFactory.KEY_NUM7, this.gameKeyFactory.KEY_NUM8, this.gameKeyFactory.KEY_NUM9, this.gameKeyFactory.KEY_POUND, this.gameKeyFactory.KEY_STAR, this.gameKeyFactory.LEFT, this.gameKeyFactory.LEVEL_DOWN, this.gameKeyFactory.LEVEL_UP, this.gameKeyFactory.NONE, this.gameKeyFactory.RIGHT, this.gameKeyFactory.UP));
        inputFactory = InputFactory_getInstance();
        
        { int index; for (index = JR_len(gameKeyArray); --index >= 0; ) {
            jtemp1 = gameKeyArray[JR_index((void *)(gameKeyArray), index)];
            inputFactory.add(jtemp1.getId(), gameKeyArray[JR_index((void *)(gameKeyArray), index)]);
        } }
   }
   virtual bool isSubmission(Input input)
   {
        if (input == this.gameKeyFactory.FIRE) {
            return true;
        }
        return false;
   }
   virtual bool isDelete(Input input)
   {
        if (input == this.gameKeyFactory.GAME_D) {
            return true;
        }
        return false;
   }
   virtual bool isBackSpace(Input input)
   {
        return false;
   }
   virtual bool isUp(Input input)
   {
        if (input == this.gameKeyFactory.UP) {
            return true;
        }
        return false;
   }
   virtual bool isDown(Input input)
   {
        if (input == this.gameKeyFactory.DOWN) {
            return true;
        }
        return false;
   }
   virtual bool isLeft(Input input)
   {
        if (input == this.gameKeyFactory.LEFT) {
            return true;
        }
        return false;
   }
   virtual bool isRight(Input input)
   {
        if (input == this.gameKeyFactory.RIGHT) {
            return true;
        }
        return false;
   }
   virtual bool isEnter(Input input)
   {
        if (input == this.gameKeyFactory.FIRE) {
            return true;
        }
        return false;
   }
};

J2MEKeyFactory J2MEKeyFactory_instance;

void J2MEKeyFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   J2MEKeyFactory_instance = (J2MEKeyFactory { }).jinit_J2MEKeyFactory_0();
}

J2MEKeyFactory J2MEKeyFactory_getInstance()
{
        return (J2MEKeyFactory_jclinit(), J2MEKeyFactory_instance);
}


