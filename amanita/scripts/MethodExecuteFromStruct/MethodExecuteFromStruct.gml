///@param struct
///@param method
function MethodExecuteFromStruct(struct, _method){
	var funcIndex = method_get_index(struct[$ _method]);
	script_execute(funcIndex);
}