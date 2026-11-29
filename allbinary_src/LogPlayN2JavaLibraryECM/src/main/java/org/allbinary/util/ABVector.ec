/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.util
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Vector"

public class ABVector : Vector
{
public:

   ABVector jinit_ABVector_0()
   {
      jinit_Vector_0();
      return this;
   }
   virtual void ensureCapacity(int minCapacity)
   {
        Vector::ensureCapacity(minCapacity);
   }
   virtual int capacity()
   {
        return Vector::capacity();
   }
   virtual int size()
   {
        return Vector::size();
   }
   virtual bool isEmpty()
   {
        return Vector::isEmpty();
   }
   virtual bool contains(JObject obj)
   {
        return Vector::contains(obj);
   }
   virtual int indexOf_1(JObject obj)
   {
        return Vector::indexOf_1(obj);
   }
   virtual int lastIndexOf_1(JObject obj)
   {
        return Vector::lastIndexOf_1(obj);
   }
   virtual JObject elementAt(int index)
   {
        return Vector::elementAt(index);
   }
   virtual JObject firstElement()
   {
        return Vector::firstElement();
   }
   virtual JObject lastElement()
   {
        return Vector::lastElement();
   }
   virtual void setElementAt(JObject obj, int index)
   {
        Vector::setElementAt(obj, index);
   }
   virtual void removeElementAt(int index)
   {
        Vector::removeElementAt(index);
   }
   virtual void addElement(JObject obj)
   {
        Vector::addElement(obj);
   }
   virtual void insertElementAt(JObject obj, int index)
   {
        Vector::insertElementAt(obj, index);
   }
   virtual bool removeElement(JObject obj)
   {
        return Vector::removeElement(obj);
   }
   virtual void removeAllElements()
   {
        Vector::removeAllElements();
   }
   virtual JObject clone()
   {
        return Vector::clone();
   }
   virtual JObject * toArray()
   {
        return Vector::toArray();
   }
   virtual JObject set_(int index, JObject element)
   {
        return Vector::set_(index, element);
   }
   virtual bool add_1(JObject element)
   {
        return Vector::add(element);
   }
   virtual bool remove_1_Object(JObject obj)
   {
        return Vector::remove(obj);
   }
   virtual void add_2(int index, JObject element)
   {
        Vector::add(index, element);
   }
   virtual JObject remove_1_int(int index)
   {
        return Vector::remove(index);
   }
   virtual void clear()
   {
        Vector::clear();
   }
   virtual bool equals(JObject obj)
   {
        return Vector::equals(obj);
   }
   virtual int hashCode()
   {
        return Vector::hashCode();
   }
   virtual JString toString()
   {
        return Vector::toString();
   }
   virtual void removeRange(int fromIndex, int toIndex)
   {
        Vector::removeRange(fromIndex, toIndex);
   }
};


void ABVector_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


