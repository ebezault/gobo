note

	description: "[
		Eiffel repetition components (either across expressions/instructions,
		quantifier expressions, repeat instructions or loop instructions).
	]"

	library: "Gobo Eiffel Tools Library"
	copyright: "Copyright (c) 2024-2026, Eric Bezault and others"
	license: "MIT License"

deferred class ET_REPETITION_COMPONENT

inherit

		ET_AST_NODE

feature -- Status report

	has_old_variant_syntax: BOOLEAN
			-- Does the variant clause appears after the invariant clause
			-- (instead of before the end keyword as specified in ECMA)?
		do
			-- Result := False
		end

	has_result: BOOLEAN
			-- Does the entity 'Result' appear in current repetition component
			-- or (recursively) in one of its subexpressions?
		do
			Result := attached until_conditional as l_until_conditional and then l_until_conditional.expression.has_result or
				attached invariant_part as l_invariant_part and then l_invariant_part.has_result or
				attached variant_part as l_variant_part and then l_variant_part.expression.has_result
		end

	has_address_expression: BOOLEAN
			-- Does an address expression appear in current repetition component
			-- or (recursively) in one of its subexpressions?
		do
			Result := attached until_conditional as l_until_conditional and then l_until_conditional.expression.has_address_expression or
				attached invariant_part as l_invariant_part and then l_invariant_part.has_address_expression or
				attached variant_part as l_variant_part and then l_variant_part.expression.has_address_expression
		end

	has_agent: BOOLEAN
			-- Does an agent appear in current repetition component
			-- or (recursively) in one of its subexpressions?
		do
			Result := attached until_conditional as l_until_conditional and then l_until_conditional.expression.has_agent or
				attached invariant_part as l_invariant_part and then l_invariant_part.has_agent or
				attached variant_part as l_variant_part and then l_variant_part.expression.has_agent
		end

	has_typed_object_test: BOOLEAN
			-- Does a typed object-test appear in current repetition component
			-- or (recursively) in one of its subexpressions?
		do
			Result := attached until_conditional as l_until_conditional and then l_until_conditional.expression.has_typed_object_test or
				attached invariant_part as l_invariant_part and then l_invariant_part.has_typed_object_test or
				attached variant_part as l_variant_part and then l_variant_part.expression.has_typed_object_test
		end

feature -- Access

	invariant_part: detachable ET_LOOP_INVARIANTS
			-- Invariant part
		deferred
		end

	variant_part: detachable ET_VARIANT
			-- Variant part
		deferred
		end

	until_conditional: detachable ET_CONDITIONAL
			-- Until conditional
		deferred
		end

	loop_body: detachable ET_AST_NODE
			-- Loop body
		deferred
		end

	loop_marker: detachable ET_AST_LEAF
			-- Actual beginning of `loop_body`
		deferred
		end
		
	end_keyword: detachable ET_KEYWORD
			-- 'end' keyword
		deferred
		end

	end_marker: detachable ET_AST_LEAF
			-- End marker
		do
			Result := end_keyword
		end

end
