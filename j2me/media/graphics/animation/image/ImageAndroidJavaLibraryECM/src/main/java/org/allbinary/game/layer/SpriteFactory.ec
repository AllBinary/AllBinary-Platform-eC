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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SpriteFactoryInterface"
import "LogUtil"
import "Sprite"
import "Image"

public class SpriteFactory : JObject
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "SpriteFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_SpriteFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }

   SpriteFactory jinit_SpriteFactory_0()
   {
      jinit_JObject_0();
      jfields_SpriteFactory();
      return this;
   }
   virtual Sprite createSprite(Image image, int frameWidth, int frameHeight)
   {
        return (Sprite { }).jinit_Sprite_5(image, frameWidth, frameHeight, image.getWidth() / frameWidth, image.getHeight() / frameHeight);
   }
};

SpriteFactory SpriteFactory_instance;

void SpriteFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SpriteFactory_instance = (SpriteFactory { }).jinit_SpriteFactory_0();
}

SpriteFactory SpriteFactory_getInstance()
{
        return (SpriteFactory_jclinit(), SpriteFactory_instance);
}


