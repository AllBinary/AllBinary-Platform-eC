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
// package org.allbinary.game.layer.hud.basic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HealthGraphic"
import "Image"
import "ImageCacheFactory"
import "AnimationInterface"
import "HealthInterface"
import "Anchor"
import "Graphics"

public class ImageHealthGraphic : HealthGraphic
{
public:
   Image * image;
   ImageHealthGraphic jinit_ImageHealthGraphic_4(JObject animationInterface, JObject healthInterface, int location, int direction)
   {
      Image jtemp1;
      {
        ImageCacheFactory imageCacheFactory;
        jinit_HealthGraphic_4(animationInterface, healthInterface, location, direction);
        this.image = ((Image *) JR_newArray(sizeof(Image), this.healthInterface.getMaxHealth()));
        imageCacheFactory = ImageCacheFactory_getInstance();
        { int numOfHealth; for (numOfHealth = 0; numOfHealth <= this.max; numOfHealth++) {
            this.image[numOfHealth] = imageCacheFactory.get_(this, numOfHealth + 1 * 10, 10);
        } }
        { int numOfHealth; for (numOfHealth = 0; numOfHealth <= this.max; numOfHealth++) {
            { int index; for (index = 0; index < numOfHealth; index++) {
                jtemp1 = this.image[numOfHealth];
                this.animationInterface.paint(jtemp1.getGraphics(), numOfHealth * 10, 0);
            } }
        } }
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
        graphics.drawImage(this.image[this.max], this.x, this.y, (Anchor_jclinit(), Anchor_TOP_LEFT));
   }
};


void ImageHealthGraphic_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


