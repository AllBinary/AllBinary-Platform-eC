// Generated Code Do Not Modify
// package org.apache.commons.fileupload
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "FileItemStream"
import "StreamUtil"
import "InputStream"
import "ByteArrayOutputStream"
import "StringMaker"
import "AbFileNativeUtil"
import "FileItem"
import "AbFile"

public class FileItemUtil : JObject
{
public:
   LogUtil logUtil;
   JString DEFAULT_CHARSET;

   void jfields_FileItemUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.DEFAULT_CHARSET = JR_lit("ISO-8859-1");
   }

   FileItemUtil jinit_FileItemUtil_0()
   {
      jinit_JObject_0();
      jfields_FileItemUtil();
      return this;
   }
   virtual JString getString_1_byteA(char * byteArray)
   {
        return JString_fromChars((void *)(byteArray), this.DEFAULT_CHARSET);
   }
   virtual JString getString_1_FileItemStream(FileItemStream fileItem)
   {
        return JString_fromChars((void *)(this.getBytes(fileItem)), this.DEFAULT_CHARSET);
   }
   virtual char * getBytes(FileItemStream fileItem)
   {
        StreamUtil streamUtil;
        InputStream inputStream;
        ByteArrayOutputStream outputStream;
        streamUtil = StreamUtil_getInstance();
        inputStream = null;
        outputStream = null;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            inputStream = fileItem.openStream();
            outputStream = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
            if (fileItem.isFormField()) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("FileItemStream FieldName: ")), JR_ofObject(fileItem.getFieldName())), this, JR_lit("write()"));
            } else {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Uploaded File FieldName: "));
                stringBuffer.append(fileItem.getFieldName());
                stringBuffer.append(JR_lit(" name = "));
                stringBuffer.append(fileItem.getName());
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("write()"));
            }
            outputStream = ((ByteArrayOutputStream)(streamUtil.get_(inputStream, outputStream, (void *)(((char *) JR_newArray(sizeof(char), 16384))))));
            { char * jreturnValue = outputStream.toByteArray(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            jrethrow1 = jcaught1;
            }
            streamUtil.close(outputStream);
            streamUtil.close(inputStream);
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void write(FileItem fileItem, AbFile file)
   {
        fileItem.write(AbFileNativeUtil_get_(file));
   }
};

FileItemUtil FileItemUtil_instance;

void FileItemUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FileItemUtil_instance = (FileItemUtil { }).jinit_FileItemUtil_0();
}

FileItemUtil FileItemUtil_getInstance()
{
        return (FileItemUtil_jclinit(), FileItemUtil_instance);
}


