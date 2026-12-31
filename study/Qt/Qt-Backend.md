
## Overview
### 1.Qt  is a frame work that have front end and back end
-  front end is qml +js
- back end  qt core + c++

### 2. Qt meta object system
 **meta object system is the runtime information qt adds to cpp**
 1- every Qobject class or any class derived from it get a table
 2- table descriping : properties signals , slots , invokables cales qmetaobject
 3- this table can be found and called by name while the program run
### 3. Qml engine
- register qml element in the qml module 
- creating setting the objects when i make it in qml it create qmeta object
- Binding qml engine call getter or setters and connected with signal
-  calling functions Q_invokable 
- Signals handing connect the signals with handlers onClicked()is a hundler for click signal 
-  expose enums Qenum
- converting types  ``` text : (float)
  ``
-  
  