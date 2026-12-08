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
// package org.allbinary.logic.io
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputStream"
import "FileInputStream"
import "FileNotFoundException"
import "IOException"
import "FileChannel"

public class AbFileInputStream : InputStream
{
public:
   FileInputStream fileInputStream;
   AbFileInputStream jinit_AbFileInputStream_1(FileInputStream fileInputStream)
   {
      jinit_InputStream_0();
      {
        this.fileInputStream = fileInputStream;
      }
      return this;
   }
   virtual void mark(int readlimit)
   {
        this.fileInputStream.mark(readlimit);
   }
   virtual bool markSupported()
   {
        return this.fileInputStream.markSupported();
   }
   virtual void reset()
   {
        this.fileInputStream.reset();
   }
   virtual int available()
   {
        return this.fileInputStream.available();
   }
   virtual void close()
   {
        this.fileInputStream.close();
   }
   virtual FileChannel getChannel()
   {
        return this.fileInputStream.getChannel();
   }
   virtual int read_0()
   {
        return this.fileInputStream.read();
   }
   virtual int read_1(char * b)
   {
        return this.fileInputStream.read((void *)(b));
   }
   virtual int read_3(char * buffer, int offset, int count)
   {
        return this.fileInputStream.read((void *)(buffer), offset, count);
   }
   virtual int64 skip(int64 n)
   {
        return this.fileInputStream.skip(n);
   }
};


void AbFileInputStream_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


