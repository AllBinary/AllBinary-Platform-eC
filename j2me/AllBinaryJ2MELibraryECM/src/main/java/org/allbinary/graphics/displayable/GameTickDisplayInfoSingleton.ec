/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.graphics.displayable
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DisplayInfoSingleton"

public class GameTickDisplayInfoSingleton : JObject
{
public:
   DisplayInfoSingleton displayInfoSingleton;
   int lastWidth;
   int lastHeight;
   int lastHalfWidth;
   int lastHalfHeight;

   void jfields_GameTickDisplayInfoSingleton()
   {
    this.displayInfoSingleton = DisplayInfoSingleton_getInstance();
    this.lastWidth = this.displayInfoSingleton.getLastWidth();
    this.lastHeight = this.displayInfoSingleton.getLastHeight();
    this.lastHalfWidth = this.displayInfoSingleton.getLastHalfWidth();
    this.lastHalfHeight = this.displayInfoSingleton.getLastHalfHeight();
   }

   GameTickDisplayInfoSingleton jinit_GameTickDisplayInfoSingleton_0()
   {
      jinit_JObject_0();
      jfields_GameTickDisplayInfoSingleton();
      return this;
   }
   virtual void update()
   {
        this.lastWidth = this.displayInfoSingleton.getLastWidth();
        this.lastHeight = this.displayInfoSingleton.getLastHeight();
        this.lastHalfWidth = this.displayInfoSingleton.getLastHalfWidth();
        this.lastHalfHeight = this.displayInfoSingleton.getLastHalfHeight();
   }
   virtual int getLastWidth()
   {
        return this.lastWidth;
   }
   virtual int getLastHeight()
   {
        return this.lastHeight;
   }
   virtual int getLastHalfWidth()
   {
        return this.lastHalfWidth;
   }
   virtual int getLastHalfHeight()
   {
        return this.lastHalfHeight;
   }
};

GameTickDisplayInfoSingleton GameTickDisplayInfoSingleton_instance;

void GameTickDisplayInfoSingleton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameTickDisplayInfoSingleton_instance = (GameTickDisplayInfoSingleton { }).jinit_GameTickDisplayInfoSingleton_0();
}

GameTickDisplayInfoSingleton GameTickDisplayInfoSingleton_getInstance()
{
        return (GameTickDisplayInfoSingleton_jclinit(), GameTickDisplayInfoSingleton_instance);
}


