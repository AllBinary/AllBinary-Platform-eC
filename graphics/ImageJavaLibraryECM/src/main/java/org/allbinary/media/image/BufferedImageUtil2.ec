// Generated Code Do Not Modify
// package org.allbinary.media.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageUtil"
import "BufferedImage"
import "Graphics2D"

public class BufferedImageUtil2 : JObject
{
public:
   ImageUtil imageUtil;

   void jfields_BufferedImageUtil2()
   {
    this.imageUtil = ImageUtil_getInstance();
   }

   BufferedImageUtil2 jinit_BufferedImageUtil2_0()
   {
      jinit_JObject_0();
      jfields_BufferedImageUtil2();
      return this;
   }
   virtual BufferedImage createSpriteImage(BufferedImage * bufferedImageArray)
   {
        int columns;
        int max;
        int rows;
        BufferedImage bufferedImage;
        Graphics2D g;
        int columnIndex;
        int rowIndex;
        columns = JR_len(bufferedImageArray);
        max = columns;
        rows = 0;
        if (JR_len(bufferedImageArray) < columns) {
            columns = JR_len(bufferedImageArray);
        }
        rows = (JR_len(bufferedImageArray) / columns);
        if (JR_len(bufferedImageArray) % columns != 0) {
            rows++;
        }
        bufferedImage = this.imageUtil.create(bufferedImageArray[0].getWidth(null) * columns, bufferedImageArray[0].getHeight(null) * rows);
        g = bufferedImage.createGraphics();
        columnIndex = 0;
        rowIndex = 0;
        { int index; for (index = 0; index < JR_len(bufferedImageArray); index++) {
            if (index / max != 0 && index % max == 0) {
                rowIndex++;
                columnIndex = 0;
            }
            g.drawImage(bufferedImageArray[index], bufferedImageArray[index].getWidth(null) * columnIndex, bufferedImageArray[index].getHeight(null) * rowIndex, bufferedImageArray[index].getWidth(null), bufferedImageArray[index].getHeight(null), null);
            columnIndex++;
        } }
        g.dispose();
        return bufferedImage;
   }
};

BufferedImageUtil2 BufferedImageUtil2_instance;

void BufferedImageUtil2_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BufferedImageUtil2_instance = (BufferedImageUtil2 { }).jinit_BufferedImageUtil2_0();
}

BufferedImageUtil2 BufferedImageUtil2_getInstance()
{
        return (BufferedImageUtil2_jclinit(), BufferedImageUtil2_instance);
}


