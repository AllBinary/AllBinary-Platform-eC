/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ABCustomImageItem"
import "Animation"
import "LayerInterfaceFactoryInterface"
import "Image"
import "BasicColor"
import "Graphics"

public class LayerInterfaceFactoryImageItem : ABCustomImageItem
{
public:
   Animation * animationArray;
   JObject layerInterfaceFactoryInterface;
   LayerInterfaceFactoryImageItem jinit_LayerInterfaceFactoryImageItem_7(JString label, Image img, int layout, JString altText, BasicColor basicColor, Animation * animationArray, JObject layerInterfaceFactoryInterface)
   {
      {
        jinit_ABCustomImageItem_6(label, img, layout, altText, basicColor, 0);
        this.animationArray = animationArray;
        this.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface;
      }
      return this;
   }
   virtual JObject getLayerInterfaceFactoryInterface()
   {
        return this.layerInterfaceFactoryInterface;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
      Animation jtemp1;
        ABCustomImageItem::paintXY(graphics, x, y);
        
        { int index; for (index = JR_len(this.animationArray); --index >= 0; ) {
            jtemp1 = this.animationArray[JR_index((void *)(this.animationArray), index)];
            jtemp1.paintXY(graphics, x, y);
        } }
   }
};


void LayerInterfaceFactoryImageItem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


