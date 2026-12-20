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
// package org.allbinary.game.layer.geographic.map
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MiniMapLayer"
import "NullImage"
import "Image"
import "BasicGeographicMap"
import "ViewPositionBase"
import "PaintableToImageUtil"
import "Anchor"
import "Graphics"

public class ImageMiniMapLayer : MiniMapLayer
{
public:
   Image image;
   int anchor;

   void jfields_ImageMiniMapLayer()
   {
    this.image = (NullImage_jclinit(), NullImage_NULL_IMAGE);
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   ImageMiniMapLayer jinit_ImageMiniMapLayer_2(BasicGeographicMap geographicMapInterface, ViewPositionBase viewPosition)
   {
      {
        jinit_MiniMapLayer_2(geographicMapInterface, viewPosition);
        jfields_ImageMiniMapLayer();
      }
      return this;
   }
   virtual void init()
   {
        int aWidth;
        int aHeight;
        aWidth = this.allBinaryTiledLayer.getWidth();
        aHeight = this.allBinaryTiledLayer.getHeight();
        this.image = PaintableToImageUtil_getImage(this.allBinaryTiledLayer, aWidth, aHeight);
   }
   virtual void paint(Graphics graphics)
   {
        graphics.drawImage_4_Imageintintint(this.image, this.x, this.y, this.anchor);
        this.paintDots(graphics);
   }
};


void ImageMiniMapLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


