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
// package org.allbinary.media.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Color"
import "Canvas"
import "Bitmap"
import "Paint"
import "AndroidImageInterface"
import "Image"
import "Matrix"

public class AndroidImageUtil : JObject
{
public:

   AndroidImageUtil jinit_AndroidImageUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void paintBitmap(Bitmap bitmap, Bitmap originalBitmap, Paint paint)
   {
        Canvas canvas;
        bitmap.eraseColor(Color_TRANSPARENT);
        canvas = (Canvas { }).jinit_Canvas_0();
        canvas.setBitmap(bitmap);
        canvas.drawBitmap(originalBitmap, 0.0f, 0.0f, paint);
   }
   virtual void paint(Image image, Image originalImage, Paint paint)
   {
        JObject androidImage;
        Canvas canvas;
        JObject originalAndroidImage;
        androidImage = ((JObject)(image));
        
        ((Bitmap)((void * (*)(void *))JR_method(androidImage, "getBitmap"))(androidImage)).eraseColor(Color_TRANSPARENT);
        canvas = ((Canvas)((void * (*)(void *))JR_method(androidImage, "getCanvas"))(androidImage));
        originalAndroidImage = ((JObject)(originalImage));
        canvas.drawBitmap(((Bitmap)((void * (*)(void *))JR_method(originalAndroidImage, "getBitmap"))(originalAndroidImage)), 0.0f, 0.0f, paint);
   }
   virtual void rotate(Image image, Image originalImage, Matrix matrix, Paint paint)
   {
        JObject androidImage;
        Canvas canvas;
        JObject originalAndroidImage;
        androidImage = ((JObject)(image));
        
        ((Bitmap)((void * (*)(void *))JR_method(androidImage, "getBitmap"))(androidImage)).eraseColor(Color_TRANSPARENT);
        canvas = ((Canvas)((void * (*)(void *))JR_method(androidImage, "getCanvas"))(androidImage));
        canvas.concat(matrix);
        originalAndroidImage = ((JObject)(originalImage));
        canvas.drawBitmap(((Bitmap)((void * (*)(void *))JR_method(originalAndroidImage, "getBitmap"))(originalAndroidImage)), 0.0f, 0.0f, paint);
   }
};

AndroidImageUtil AndroidImageUtil_instance;

void AndroidImageUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AndroidImageUtil_instance = (AndroidImageUtil { }).jinit_AndroidImageUtil_0();
}

AndroidImageUtil AndroidImageUtil_getInstance()
{
        return (AndroidImageUtil_jclinit(), AndroidImageUtil_instance);
}


