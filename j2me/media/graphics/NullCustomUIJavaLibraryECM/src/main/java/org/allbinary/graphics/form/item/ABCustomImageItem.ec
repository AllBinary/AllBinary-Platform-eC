// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ABCustomItem"
import "Image"
import "BasicColor"
import "NullImage"

public class ABCustomImageItem : ABCustomItem
{
public:
   int yOffset;

   void jfields_ABCustomImageItem()
   {
    this.yOffset = 0;
   }
   ABCustomImageItem jinit_ABCustomImageItem_6(JString label, Image image, int layout, JString altText, BasicColor basicColor, int yOffset)
   {
      {
        jinit_ABCustomItem_3(label, basicColor, basicColor);
        jfields_ABCustomImageItem();
      }
      return this;
   }
   virtual Image getImage()
   {
        return (NullImage_jclinit(), NullImage_NULL_IMAGE);
   }
};


void ABCustomImageItem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


