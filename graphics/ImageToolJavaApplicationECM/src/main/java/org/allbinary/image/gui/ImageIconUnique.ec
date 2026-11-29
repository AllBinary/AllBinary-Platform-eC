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
// package org.allbinary.image.gui
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageIcon"
import "BufferedImage"

public class ImageIconUnique : ImageIcon
{
public:
   int id;
   ImageIconUnique jinit_ImageIconUnique_2(BufferedImage bufferedImage, int index)
   {
      {
        jinit_ImageIcon_1(bufferedImage);
        this.setId(index);
      }
      return this;
   }
   virtual int getId()
   {
        return this.id;
   }
   virtual void setId(int id)
   {
        this.id = id;
   }
};


void ImageIconUnique_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


